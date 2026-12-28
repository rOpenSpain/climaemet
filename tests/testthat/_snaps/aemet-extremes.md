# aemet_extremes_clim validates its inputs

    Code
      aemet_extremes_clim(NULL)
    Condition
      Error in `aemet_extremes_clim()`:
      ! `station` cannot be NULL.

---

    Code
      aemet_extremes_clim("NULL", parameter = NULL)
    Condition
      Error in `aemet_extremes_clim()`:
      ! `parameter` cannot be NULL.

---

    Code
      aemet_extremes_clim("NULL", parameter = TRUE)
    Condition
      Error in `aemet_extremes_clim()`:
      ! `parameter` must be a character string, not `TRUE`.

---

    Code
      aemet_extremes_clim("NULL", parameter = "ABC")
    Condition
      Error in `aemet_extremes_clim()`:
      ! `parameter` must be one of "T", "P", or "V".

# aemet_extremes_clim preserves unparsed responses

    Code
      v <- aemet_extremes_clim("B013X", parameter = "V")
    Message
      ! Cannot convert to <tibble>. Returning a list.

---

    Code
      p <- aemet_extremes_clim("B013X", parameter = "P")
    Message
      ! Cannot convert to <tibble>. Returning a list.

