# frozen_string_literal: true

require_relative 'dice'
require_relative 'monster'
require_relative 'player'
require_relative 'directions'
require_relative 'orientation'

class Labyrinth

  @@BLOCK_CHAR = 'X'
  @@EMPTY_CHAR = '-'
  @@MONSTER_CHAR = 'M'
  @@COMBAT_CHAR = 'C'
  @@EXIT_CHAR = 'E'
  @@ROW = 0
  @@COL = 1

  def initialize(n_rows, n_cols, exit_row, exit_col)
    @n_rows = n_rows
    @n_cols = n_cols
    @exit_row = exit_row
    @exit_col = exit_col
    @labyrinth = Array.new(@n_rows) { Array.new(@n_cols, @@EMPTY_CHAR) }
    @monsters = Array.new(@n_rows) { Array.new(@n_cols) }
    @players = Array.new(@n_rows) { Array.new(@n_cols) }

  end

  def spread_players(players)
    for i in 0..@players.length
      p = @players[i]
      pos = random_empty_pos
      putPlayer2D(-1, -1, pos[ROW], pos[COL], p)
    end
  end

  def have_a_winner
    return (@row == @exit_row && @col == @exit_col)
  end

  def to_s
    texto = "Labyrinth\n"
    for i in 0...@n_rows
      for j in 0...@n_cols
        texto += @labyrinth[i][j].to_s + " "
      end
      texto += "\n"
    end
    return texto
  end

  def add_pos(monster, row, col)
    if row < 0 || row >= @n_rows || col < 0 || col >= @n_cols
      return false
    end

    if @labyrinth[row][col] == @@BLOCK_CHAR || @labyrinth[row][col] == @@MONSTER_CHAR
      return false
    end

    @monsters[row][col] = monster

    if @players[row][col] != nil
      @labyrinth[row][col] = @@COMBAT_CHAR
    else
      @labyrinth[row][col] = @@MONSTER_CHAR
    end

    return true
  end

  def put_player(direction, player)
    oldRow = player.getRow
    oldCol = player.getCol
    newPos = dir2pos(oldRow, oldCol, direction)
    if !pos_ok(newPos[@@ROW], newPos[@@COL])
      return nil
    end
    putPlayer2D(oldRow, oldCol, newPos[@@ROW], newPos[@@COL], player)
  end

  def add_block(orientation, start_row, start_col, length)
    incRow
    incCol
    if orientation == Orientation::VERTICAL
      incRow = 1
      incCol = 0
    else
      incRow = 0
      incCol = 1
    end
    row = start_row
    col = start_col
    while pos_ok(row, col) && empty_pos(row, col) && length > 0
      @labyrinth[row][col] = @@BLOCK_CHAR
      length -= 1
      row += incRow
      col += incCol
    end
  end

  def void_moves(row, col)
    temp = Array.new(4)
    count = 0
    if can_step_on(row+1,col)
      temp[count] = Directions::DOWN
      count += 1
    end
    if can_step_on(row-1,col)
      temp[count] = Directions::UP
      count += 1
    end
    if can_step_on(row,col+1)
      temp[count] = Directions::RIGHT
      count += 1
    end
    if can_step_on(row,col-1)
      temp[count] = Directions::LEFT
      count += 1
    end
    result = Array.new(count)
    for i in 0..count
      result[i] = temp[i]
    end
    return result
  end

  def pos_ok(row, col)
    return (row >= 0 && row < @n_rows && col >= 0 && col < @n_cols)
  end

  def empty_pos(row, col)
    return (@labyrinth[row][col] == @@EMPTY_CHAR)
  end

  def monster_pos(row, col)
    return (@labyrinth[row][col] == @@MONSTER_CHAR)
  end

  def exit_pos(row, col)
    return (@labyrinth[row][col] == @@EXIT_CHAR)
  end

  def combat_pos(row, col)
    return (@labyrinth[row][col] == @@COMBAT_CHAR)
  end

  def can_step_on(row, col)
    return (pos_ok(row, col) && (empty_pos(row, col) || monster_pos(row, col) || exit_pos(row, col)))
  end

  def update_old_pos(row, col)
    if pos_ok(row, col)
      if @labyrinth[row][col] == @@COMBAT_CHAR
        @labyrinth[row][col] = @@MONSTER_CHAR
      else
        @labyrinth[row][col] = @@EMPTY_CHAR
      end
    end
  end

  def dir2pos(row, col, direction)
    new_row = row
    new_col = col

    if direction == Directions::UP
      new_row = row - 1
    elsif direction == Directions::DOWN
      new_row = row + 1
    elsif direction == Directions::LEFT
      new_col = col - 1
    elsif direction == Directions::RIGHT
      new_col = col + 1
    end

    return [new_row, new_col]
  end

  def random_empty_pos
    row = 0
    col = 0
    begin
      row = Dice.randomPos(@n_rows)
      col = Dice.randomPos(@n_cols)
    end while @labyrinth[row][col] != @@EMPTY_CHAR
    return [row, col]
  end

end

