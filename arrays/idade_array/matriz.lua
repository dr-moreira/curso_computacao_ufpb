local printf = function(s, ...)
  return io.write(s:format(...))
end -- function

function SearchMatriz(matriz, n)
  local found = false
  for i = 1, 3 do
    for j = 1, 3 do
      if matriz[i][j] == n then
        found = true
        break
      end
    end
  end
  return found
end

function InsertMatriz(matriz)
  print("Digite os elementos da matriz 3x3 (valores únicos)")

  for i = 1, 3 do
    for j = 1, 3 do
      local n
      repeat
        printf("Elemento [%d][%d]: ", i, j)
        n = io.read("n")
        if SearchMatriz(matriz, n) then
          print("Elemento já existe na matriz! Digite outro número.")
        end
      until not SearchMatriz(matriz, n)
      matriz[i][j] = n
    end
  end
end

function PrintMatriz(matriz)
  for i = 1, 3 do
    printf("\n")
    for j = 1, 3 do
      printf(" %i", matriz[i][j])
    end
  end
end

local matriz = {
  {}, {}, {}
}

InsertMatriz(matriz)
PrintMatriz(matriz)
