Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701951;
	b=vAlIs3HuXIgv+SIZK7RzcSW1V3HLtemhIyStSTi9HWSax0UfYbPGyhXvSyOhuE35dO10
	 hywzuP+Wstg5Iiysbt7W+g5YZqZYc6YNcKtXgUNnU9Xzw0/DymgaZneYXxbT5XYdRrXDg
	 gFR9fDbPApMVs/Vp7i0eqorbkLnGc8jByJyMihtJ6yDx+EioOan9PVO4qh3J8BH6jkM8n
	 B/sAMcmv8sBVVov1g6TJl5K5scDpfDpQV/RfjpIOK1G/sLcWP8aBal2zHFLOmR1VyO1y9
	 p4noe0WOpGnGJRORNdjChy4ghiZ7W1HPzrtErzTmIJo6p3Y6sy+lJvkts4ln/dWgREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=04divSDB7OH1GZs0oFOd3YVnmIv2hMNmLrtzvcF9vos=;
	b=icD1anonVW47OsS5407tFFkTyVGXGCpDGbE8AJroMT8dHWe4nZOGPk6H1poK8DkA+1XV
	 GqKZIszkIbLFx8Pu81hEvIXShtHnDqQ3ajfsbGaZmwO4IkDUAZzcw6sYjDMGUNIS4+MmV
	 8bVmjPlJ6bnMWmzHybX6+qj8YiaJjB1UPI22v7VEbQMZajCLSkKJWmNgcKl6bmvWmuhl/
	 gEj3SyiVRFX5SZoz/6pTAFIqoyLyVtHrboJFASViHcxBwphpGphLFzo7Ed8R5ouEc1cv+
	 5vKHFGm9TmSbFK3lxe+H4dydOghKX9ktYgPUua24CqNx7+DJU+4cMBK4hBF5u+8Kfjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INWKmNnb;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4269606A333
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4269606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INWKmNnb
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04ad2c46dso1983785ad.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701950; x=1797306750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04divSDB7OH1GZs0oFOd3YVnmIv2hMNmLrtzvcF9vos=;
        b=INWKmNnbOw9zlAnk+bVbU72vcTUBSfQa4wLHtF7va3HdwFrwx0LKCerv9EEAgn37f/
         6SBmABy9hPBLL49WA0J2/90M92LL6rbhG+UiUyCwnf73WQMydyKb36Q3qXB1SalgFv2y
         VUbqhHlB+y7PL5vg9SNV2O+SeEirhXx+TkMiJ4cdDL6WCbpWtTsfkG5CB8cdxLiSKGEy
         FFelr5J+ZEyA+JbQqh4eVJ7jtbIYxDY3Gki2g9/+aO34bmI1eJSQXULwM5MxmPlUkJPO
         +x7gUP9rIOOuMJ6RqKDiTpCbbHXE24h6nR0FN1WwTUSgYvFWdlZ6uEPZ72PT4f/PCcc9
         y1Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701950; x=1797306750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04divSDB7OH1GZs0oFOd3YVnmIv2hMNmLrtzvcF9vos=;
        b=s2ZbVounLAZqQDewFwFWGxtJDLoiJJXxLCqK3KgjVwoSFt+t15sKPmvc7VnLIMfT51
         LYlL2AJq2jPzKtWDxputcl01A0eNXY/pjEuKZxrM9AAbWwDM1f0ytJiyZ9rF8DiUWU1E
         7l98cpy9kStlMHd8E2VX8z6kX68NRBf7/CIuxLFicO95J9+PQJIGM9lGWAa3aQXRV1+N
         2yN63iSllffCZG3dbpF+WUL5La3mCazGNu/DFpF1aH2ZVrTlU4fVdY5iiuUSJLcWhETD
         WWdzIN+aTBH8OAJ0LBA2PCDh+v4xtuhhD4BJmvdDlHzMU3xVzrvkrtd8FkgvsTtigg3d
         yZ4A==
X-Forwarded-Encrypted: i=1; AL+hErFJ8Sz2eU/TlE/PAje8rAaIin+TJzWgM7k0jy1Cb7mad526bPECuAVuG4Q4/Q46LcHOvxeJqZfC8rt2/L0aJRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmaKPtEa/Egf4SSDb8oMyWp/Y1f+aYSwalKIGqCk5kZ72TxfH5
	8CNIGsmiouin+vVM43u1A7h0IACWtJgBKJN+oS+qw8nf+FuG7UeA3Tek
X-Gm-Gg: AZFdTZf7RuPvVphnta4I3WiGWMY1QM3byCFo1hNo2ym6sUXbH8ZjU1VV8xSCsKPE0gV
	IitnKhnLx7TMbFM0516XdoIqEC6S0BNo5xvIbY5mQShDym4lBaGZP78vE2HXXbN6i0qByecwz5q
	ifmPdwg2oPldIN2Z6zoggBSfd1lodYan6cVEiZlVgfkr4id80xZ9bMUhCodgZ6Q5ccwHhcvXm+A
	e+DtO2Dyp1Jh6b7OxrRnErWWNxxojVByjp/1Q/dK+rEsmAAhJGfclM039k1m+J1K6VsWXCFdRbW
	FwY/QDbqdebJAmmYqMOmOYcV7pWyJau3p8thOSbOYN1YwYXHcQzCoM9Lo0BDIfCjugbiQZ7uU64
	/CwWV18XbXtXu+MzEDC3h6/mx6k13dc37HI0/kMK2GA+v82Z3HBJDVt6eNaHAPu7Ri5+7vShn6l
	lPx8qdxAsmQ54aQ0Ti2K5PvwwvW9gDKyUz+iM6XkqP9Ssqkm8kjif4c/zASkTn2UAxejjJGI5xq
	IpCQzFnxh9KkRhhr/hpulQpbvg7vv/wJ0VWQQLwjYwvop75Yt3btN78aOP9TWjAnI2UplNuDoEx
	zzKKOzec/0FmuGBKN9oiJVcRBBZLZW1cIqglVquh728gSBiQVZND1UCm1HJcCXJki1X/9+M=
X-Received: by 2002:a17:902:e80d:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f1ba22a2f2mr127322195ad.57.1796701949885;
        Mon, 07 Dec 2026 19:52:29 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:9507:148b:5e4e:9e0c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm59246215ad.7.2026.12.07.19.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:52:29 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: [PATCH v9 5/5] selftests/ftrace: Add a stackmap basic functionality test
Date: Tue,  8 Dec 2026 11:51:13 +0800
Message-Id: <20261208035113.853398-6-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035113.853398-1-lipengfei28@xiaomi.com>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Pengfei Li <lipengfei28@xiaomi.com>

Check that stacks are deduplicated, that a reset succeeds while tracing
runs and clears the map but not the ring buffer, that the statistics
match the map, and that free waits for open readers and the next map
continues the generation.

Assisted-by: LLM
Signed-off-by: Pengfei Li <lipengfei28@xiaomi.com>
---
 .../ftrace/test.d/ftrace/stackmap-basic.tc    | 221 ++++++++++++++++++
 1 file changed, 221 insertions(+)
 create mode 100644 tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc

diff --git a/tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc b/tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc
new file mode 100644
index 000000000000..6ec7824e5022
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc
@@ -0,0 +1,221 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: ftrace - stackmap basic functionality
+# requires: stack_map stack_map_stat options/stackmap options/stacktrace events/sched/sched_switch/enable
+
+# Check deduplication, that reset clears the map but not the ring buffer,
+# that the statistics match the map, and the free and generation rules.
+
+fail() {
+    echo "FAIL: $1"
+    exit_fail
+}
+
+records() { awk '/^stack_id / { n++ } END { print n + 0 }' stack_map; }
+hits() { awk '/^stack_id / { s += $6 } END { print s + 0 }' stack_map; }
+max_ref() { awk '/^stack_id / { if ($6 > m) m = $6 } END { print m + 0 }' stack_map; }
+first_gen() { awk '/^stack_id / { print $4; exit }' stack_map; }
+stat_val() { awk -v k="$1:" '$1 == k { print $2 }' stack_map_stat; }
+
+wait_for_worker_stopped() {
+    tries=0
+    while [ "$tries" -lt 100 ]; do
+        state=
+        if state=$(awk '/^State:/ { print $2 }' "/proc/$worker/status" \
+                2>/dev/null); then
+            case "$state" in
+            T|t)
+                return 0
+                ;;
+            esac
+        else
+            return 1
+        fi
+        sleep 0.01
+        tries=$((tries + 1))
+    done
+    return 1
+}
+
+worker=
+free_pid=
+
+cleanup() {
+    exec 3<&- 2>/dev/null || :
+    [ -z "$free_pid" ] || wait "$free_pid" 2>/dev/null || :
+    disable_tracing 2>/dev/null || :
+    if [ -n "$worker" ]; then
+        kill -CONT "$worker" 2>/dev/null || :
+        kill "$worker" 2>/dev/null || :
+        wait "$worker" 2>/dev/null || :
+    fi
+    echo 0 > events/sched/sched_switch/filter 2>/dev/null || :
+    echo 0 > events/sched/sched_switch/enable 2>/dev/null || :
+    echo 0 > options/stackmap 2>/dev/null || :
+    echo 0 > options/stacktrace 2>/dev/null || :
+    echo free > stack_map 2>/dev/null || :
+}
+trap cleanup EXIT
+
+disable_tracing
+clear_trace
+echo 0 > stack_map || fail "initial stackmap reset failed"
+
+echo 1 > options/stackmap
+echo 1 > options/stacktrace
+echo 1 > events/sched/sched_switch/enable
+
+# A sleeping loop: a busy loop on an idle CPU is rarely switched out.
+(while :; do sleep 0.01; done) &
+worker=$!
+echo "prev_pid == $worker || next_pid == $worker" > \
+    events/sched/sched_switch/filter || fail "could not filter sched_switch workload"
+
+enable_tracing
+sleep 1
+
+# While the writer runs, reset only has to succeed. With it stopped and
+# tracing off, reset must leave the map empty.
+i=0
+while [ "$i" -lt 5 ]; do
+    tries=0
+    pre_hits=0
+    while [ "$tries" -lt 1000 ]; do
+        pre_hits=$(hits)
+        [ "$pre_hits" -ge 8 ] && break
+        sleep 0.01
+        tries=$((tries + 1))
+    done
+    [ "$pre_hits" -ge 8 ] ||
+        fail "active writer did not reach 8 hits before reset (got $pre_hits)"
+
+    echo 0 > stack_map || fail "stackmap reset failed with active writer"
+
+    kill -STOP "$worker" || fail "could not stop reset workload"
+    wait_for_worker_stopped ||
+        fail "reset workload did not enter the stopped state"
+    disable_tracing
+
+    echo 0 > stack_map || fail "stopped-writer verification reset failed"
+    n=$(records)
+    [ "$n" -eq 0 ] || fail "stopped-writer reset left $n records"
+    n=$(stat_val entries)
+    [ "$n" -eq 0 ] || fail "stopped-writer reset left stat entries $n"
+    # Reset leaves old cookies in the buffer; drop them.
+    clear_trace
+
+    kill -CONT "$worker" || fail "could not resume reset workload"
+    enable_tracing
+    i=$((i + 1))
+done
+
+# Wait until some record is hit twice, i.e. reused.
+i=0
+while [ "$i" -lt 100 ]; do
+    [ "$(max_ref)" -ge 2 ] && break
+    sleep 0.1
+    i=$((i + 1))
+done
+
+kill -STOP "$worker" || fail "could not stop final reset workload"
+wait_for_worker_stopped ||
+    fail "final reset workload did not enter the stopped state"
+disable_tracing
+
+entries=$(records)
+[ "$entries" -gt 0 ] || fail "stackmap did not refill after active-writer reset"
+ref=$(max_ref)
+[ "$ref" -ge 2 ] || fail "no record reused after reset ($entries records, max ref $ref)"
+
+# Nothing records now, so every stored stack and every hit is counted.
+n=$(stat_val entries)
+[ "$n" -eq "$entries" ] || fail "stat entries $n, stack_map has $entries records"
+n=$(stat_val successes)
+[ "$n" -eq "$(hits)" ] || fail "stat successes $n, stack_map has $(hits) hits"
+n=$(stat_val generation)
+[ "$n" -eq "$(first_gen)" ] || fail "stat generation $n, stack_map has $(first_gen)"
+
+kill -CONT "$worker" 2>/dev/null || :
+kill "$worker" 2>/dev/null || :
+wait "$worker" 2>/dev/null || :
+worker=
+# Without the filter, this shell's own sleeps produce the switches below.
+echo 0 > events/sched/sched_switch/filter
+
+# Stop the event before inspecting the fixed buffer and map contents.
+echo 0 > events/sched/sched_switch/enable
+trace_pairs=$(sed -n \
+    's/.*<stack_id \([0-9][0-9]*\) gen \([0-9][0-9]*\)>.*/\1:\2/p' \
+    trace | sort -u)
+[ -n "$trace_pairs" ] ||
+    fail "trace has no <stack_id N gen G> events after active-writer reset"
+
+# Every cookie left in the trace must match a current stack_map record.
+for pair in $trace_pairs; do
+    id=${pair%%:*}
+    gen=${pair##*:}
+    grep -q "^stack_id $id gen $gen " stack_map ||
+        fail "trace cookie id $id gen $gen has no current stack_map record"
+done
+
+# Reset clears the map only; the cookies in the ring buffer stay.
+gen=$(first_gen)
+before_records=$(grep "<stack_id" trace || true)
+echo 0 > stack_map || fail "stopped reset failed"
+[ "$(records)" -eq 0 ] || fail "reset did not clear the map"
+after_records=$(grep "<stack_id" trace || true)
+[ "$after_records" = "$before_records" ] || fail "reset changed the trace buffer records"
+gen=$((gen + 1))
+
+# Trace until the map holds a record, for up to 10 s.
+refill() {
+    echo 1 > events/sched/sched_switch/enable
+    enable_tracing
+    i=0
+    while [ "$(records)" -eq 0 ] && [ "$i" -lt 100 ]; do
+        sleep 0.1
+        i=$((i + 1))
+    done
+    disable_tracing
+    echo 0 > events/sched/sched_switch/enable
+}
+
+# free is refused while the option is enabled.
+if echo free > stack_map 2>/dev/null; then
+    fail "free accepted while options/stackmap is enabled"
+fi
+
+# Disabling keeps the map, so the trace can still be resolved.
+refill
+echo 0 > options/stackmap
+[ "$(records)" -gt 0 ] || fail "map released by disabling the option"
+[ "$(first_gen)" -eq "$gen" ] || fail "generation is $(first_gen) after reset (expected $gen)"
+
+# free waits for a reader that opened the map, which still reads it.
+exec 3< stack_map
+(exec 3<&-; echo free > stack_map) &
+free_pid=$!
+# The waiting writer sleeps killable (D); an exited one is a zombie (Z).
+i=0
+st=
+while [ "$i" -lt 100 ]; do
+    st=$(awk '/^State:/ { print $2 }' "/proc/$free_pid/status" 2>/dev/null)
+    [ "$st" = D ] && break
+    sleep 0.1
+    i=$((i + 1))
+done
+[ "$st" = D ] || fail "free is not blocked on the open reader (state '$st')"
+[ "$(records)" -eq 0 ] || fail "a new reader still sees the map during free"
+grep -q '^stack_id ' <&3 || fail "the open reader lost the map"
+exec 3<&-
+wait "$free_pid" || fail "free failed after the reader closed"
+free_pid=
+[ "$(records)" -eq 0 ] || fail "stack_map still has records after free"
+[ -z "$(cat stack_map_stat)" ] || fail "stack_map_stat not empty after free"
+
+# Re-enabling allocates a map that continues the generation.
+echo 1 > options/stackmap
+refill
+[ "$(records)" -gt 0 ] || fail "new map has no records"
+[ "$(first_gen)" -eq $((gen + 1)) ] ||
+    fail "generation after free is $(first_gen) (expected $((gen + 1)))"
-- 
2.34.1

