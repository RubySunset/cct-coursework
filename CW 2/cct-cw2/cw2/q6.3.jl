# These are the definitions of my convenience functions for accessing A

function getA(fieldName::String)
  return getproperty(A, Symbol(fieldName))
end

function setA(fieldName::String, value)
  setproperty!(A, Symbol(fieldName), value)
end;


# - - - - - - - - Part A - - - - - - - -

using Primes


p = getA("Q6_3_a_data_p");
a = getA("Q6_3_a_data_a");

function is_primitive_root(a, n)
    # quick-return guard and edge-cases
    if gcd(a, n) != 1  # a and n must be coprime
        return false
    elseif (n <= 1) || (a <= 1)
        throw(ArgumentError("a and n must be greater than 1"))
    elseif (n == 2) && (a == 1)  # hard-code this one
        return true
    end

    # main logic
    phi = Primes.totient(n)
    for fact in Primes.factor(Set{BigInt}, phi)
        if (powermod(a, div(phi, fact), n) == 1)
            return false
        end
    end
    return true
end

res = is_primitive_root(a, p)

println(a, " is", res ? "" : "n't", " a primitive root of ", p, "\n")

setA("Q6_3_a_ans_isprimitive", res)

# - - - - - - - - Part B - - - - - - - -

p = getA("Q6_3_b_data_p");
a = getA("Q6_3_b_data_a");

function next_primitive_root(a, p)
    for i in a+1:p-1  # +1 to skip a
        # all quick-return guards handled in this fn
        if is_primitive_root(i, p)
            return i
        end
    end
    return Int[]
end

x = next_primitive_root(a, p);
println("next primitive root from $a of $p is $x\n")

setA("Q6_3_b_ans_x", x);

# - - - - - - - - Part C - - - - - - - -

p = getA("Q6_3_c_data_p");

# p = 439, which is relatively small, so exhaustive search is feasible

roots = Int.([i for i in 2:p if is_primitive_root(i, p)])

println("primitive roots of $p are $roots")

setA("Q6_3_c_ans", roots);
