# Uniform-Sampling-BF
Alternative version to brute force using uniformly sampled permutations for an *n x n* non-symmetric square matrix.

## Parameters -
  -  *n*, size of the non-symmetric square matrix
  -  *s*, sample count for each cell. *z* = sqrt(*s*)
  -  *box_tol*, number of cells to use for next step
  -  *tests*, number of steps

## Methodology
Use **fill_vs_perm** to see where the idea for this method originated from.

At each step *t*, split the current permutation space (from the current boxes, each *(n - t + 1)!* in length) into *n<sup>2</sup>* cells, each with length *(n - t)!<sup>2</sup>* - take *s* uniformly sampled (*z x z* grid inside the cell) permutations from each.

Take the average fill-ins of each cell and order them from lowest to highest. Use the best *box_tol* cells for the next boxes.

Note that a high number of samples or cells kept at each step will slow down the brute force. The number of tests can be lowered while still maintaining a high level of accuracy.

## Functions

**fill_vs_perm** plots a heatmap of the fill-in for every permutation for the matrix using full brute force. For about *n > 6*, this takes too long. This function shows the idea behind this method and is not used further.

To find the permutation at index *k*, *k* is first converted to it's factoradic (**get_factoradic**) which is then converted to it's permutation (**get_permutation**).

Since samples per cell are in relatively close proximity to one another, each sample's permutation will always start with at least one of the same indexes. This structure is used for **get_next_permutation**.

Although converting from a permutation to it's base 10 equivalent has not been used, **get_base10** has been added for completion.

## Limitations

Due to overflow errors in MATLAB, this current version only works up to *n = 18*, although anything above that would take too long, even with an extremely low parameters (unless this brute force is only being done once). 

Using Java's **BigIntegers** with random permutations for samples works but also takes too long. These scripts have not been included. 
