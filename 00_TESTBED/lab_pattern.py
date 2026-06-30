# -*- coding: utf-8 -*-
import random

def count_violations(shapes, target_layer, is_width, min_val):
    violations = 0

    # 1. Horizontal Check
    active_violating_intervals = set() 
    active_violating_gaps = set()      
    
    for y in range(15):
        intervals = []
        for (layer, llx, lly, urx, ury) in shapes:
            if layer == target_layer and lly <= y < ury:
                if llx < urx:
                    intervals.append([llx, urx])

        if not intervals:
            active_violating_intervals = set()
            active_violating_gaps = set()
            continue
        
        intervals.sort(key=lambda x: x[0])
        merged = [intervals[0]]
        for current in intervals[1:]:
            prev = merged[-1]
            if current[0] <= prev[1]: 
                prev[1] = max(prev[1], current[1])
            else:
                merged.append(current)

        current_violating_intervals = set()
        current_violating_gaps = set()

        if is_width:
            for iv in merged:
                w = iv[1] - iv[0]
                if w < min_val:
                    iv_tuple = (iv[0], iv[1])
                    if iv_tuple not in active_violating_intervals:
                        violations += 1
                    current_violating_intervals.add(iv_tuple)
        else:
            for i in range(len(merged) - 1):
                space = merged[i+1][0] - merged[i][1]
                if space < min_val:
                    gap_tuple = (merged[i][1], merged[i+1][0])
                    if gap_tuple not in active_violating_gaps:
                        violations += 1
                    current_violating_gaps.add(gap_tuple)
                    
        active_violating_intervals = current_violating_intervals
        active_violating_gaps = current_violating_gaps


    # 2. Vertical Check
    active_violating_intervals = set() 
    active_violating_gaps = set()      
    
    for x in range(15):
        intervals = []
        for (layer, llx, lly, urx, ury) in shapes:
            if layer == target_layer and llx <= x < urx:
                if lly < ury:
                    intervals.append([lly, ury])

        if not intervals:
            active_violating_intervals = set()
            active_violating_gaps = set()
            continue
        
        intervals.sort(key=lambda x: x[0])
        merged = [intervals[0]]
        for current in intervals[1:]:
            prev = merged[-1]
            if current[0] <= prev[1]:
                prev[1] = max(prev[1], current[1])
            else:
                merged.append(current)

        current_violating_intervals = set()
        current_violating_gaps = set()

        if is_width:
            for iv in merged:
                w = iv[1] - iv[0]
                if w < min_val:
                    iv_tuple = (iv[0], iv[1])
                    if iv_tuple not in active_violating_intervals:
                        violations += 1
                    current_violating_intervals.add(iv_tuple)
        else:
            for i in range(len(merged) - 1):
                space = merged[i+1][0] - merged[i][1]
                if space < min_val:
                    gap_tuple = (merged[i][1], merged[i+1][0])
                    if gap_tuple not in active_violating_gaps:
                        violations += 1
                    current_violating_gaps.add(gap_tuple)
                    
        active_violating_intervals = current_violating_intervals
        active_violating_gaps = current_violating_gaps

    return violations

def generate_patterns(num_patterns, filename="input.txt"):
    rules = {
        0: (1, True, 2),  1: (1, False, 2),   # CO
        2: (2, True, 3),  3: (2, False, 2),   # OD
        4: (3, True, 2),  5: (3, False, 2),   # PO
        6: (4, True, 3),  7: (4, False, 2),   # M1
        8: (5, True, 4),  9: (5, False, 3),   # NP
        10: (6, True, 4), 11: (6, False, 3),  # PP
        12: (7, True, 5), 13: (7, False, 4)   # NW
    }
    
    with open(filename, 'w') as f:
        f.write(f"{num_patterns}\n")
        
        for _ in range(num_patterns):
            drc_sel = random.randint(0, 13)
            target_layer, is_width, min_val = rules[drc_sel]
            
            shapes = []
            layer_counts = {l: 0 for l in range(1, 8)}
            
            for _ in range(16):
                if random.random() < 0.15: 
                    shapes.append((0, 0, 0, 0, 0))
                    continue
                    
                if random.random() < 0.6 and layer_counts[target_layer] < 8:
                    layer = target_layer
                else:
                    avail_layers = [l for l, c in layer_counts.items() if c < 8]
                    if not avail_layers:
                        shapes.append((0, 0, 0, 0, 0))
                        continue
                    layer = random.choice(avail_layers)
                    
                layer_counts[layer] += 1
                
                llx = random.randint(0, 14)
                urx = random.randint(llx + 1, 15)
                lly = random.randint(0, 14)
                ury = random.randint(lly + 1, 15)
                
                shapes.append((layer, llx, lly, urx, ury))
            
            ans = count_violations(shapes, target_layer, is_width, min_val)
            
            f.write(f"\n{ans}\n{drc_sel}\n")
            for s in shapes:
                f.write(f"{s[0]} {s[1]} {s[2]} {s[3]} {s[4]}\n")

    # 換成這句英文！
    print(f"Successfully generated {num_patterns} patterns and wrote to {filename}!")

if __name__ == "__main__":
    generate_patterns(100)