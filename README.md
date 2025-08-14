# Magma additional config
(/home/h4xter/.local/share/nvim/lazy/magma-nvim/rplugin/python3/magma)


- In outputchunks.py

      def _get_char_pixelsize(self) -> Optional[Tuple[int, int]]:
        import os
    
        try:
            import termios
            import fcntl
            import struct
            from ueberzug.process import get_pty_slave
    
            # Intentar obtener PTY real
            pty = get_pty_slave(os.getppid())
            if pty is None:
                # Si no hay PTY, retornar tamaño fijo de carácter
                return (8, 16)
    
            with open(pty) as fd_pty:
                farg = struct.pack("HHHH", 0, 0, 0, 0)
                fretint = fcntl.ioctl(fd_pty, termios.TIOCGWINSZ, farg)
                rows, cols, xpixels, ypixels = struct.unpack("HHHH", fretint)
    
                if xpixels == 0 or ypixels == 0:
                    return (8, 16)
    
                return max(1, xpixels // cols), max(1, ypixels // rows)
    
        except Exception:
            # Cualquier error → retornar tamaño fijo
            return (8, 16)

  
- In outputbuffer.py


        # Open output window
        assert self.display_window is None
        if win_row < win_height:
            self.display_window = self.nvim.funcs.nvim_open_win(
                self.display_buffer.number,
                False,
                {
                    "relative": "win",
                    "col": 0,
                    "row": win_row,
                    "width": win_width,
                    "height": min(win_height - win_row, lineno + 1),
                    "anchor": "NW",
                    "style": "minimal" # TTTTTTTTTTHHHHHHHHHHHIIIIIIIIIIISSSSSSSSSSS
                    if self.options.output_window_borders
                    else "minimal",
                    "border": "rounded"
                    if self.options.output_window_borders
                    else "none",
                    "focusable": False,
                },
            )
