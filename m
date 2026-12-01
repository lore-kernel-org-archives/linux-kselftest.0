Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142003;
	b=pFT6fwY5281tMLa+lSKj8D2j54sNwD+9/AlSNHNFrkM+gKmKekPsyce3kaQeXC1qA5FN
	 ydozURb9yAXZgwOt9NWWvCuQ6O4NsW9Jzfys77bp8V8fbpTBOz2qL2Xh/phgZ1Qr++raG
	 vzdtrqVOWNz0D+rCRwvhdmw6TVm7OJvqJWvnWNr9S0Aa5EvQjZQ/+1WpDGX6QpiijjOM9
	 KGLw5W6UAcG+qWxxI4PBOuVTCGrCcIh9sDHClZA+1VHAndkVEtTpBvnEWQNb2a8t4mdmM
	 oXhF9MwPa6ToEJRvKCKazfuUXQFqg27kVcwugCgmUGJh8ECZPwk+y8zhWthz4TqEAew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I0d/z19rlJ1V/T1nB9ScP+51Y/xmqU7kitO6fiUzB7Q=;
	b=VySk6SE2OCXgq4ennJJdsEgCbDIj2PK3oIe4+QhTKcl364lm4x4fEzB7o+VqekVYfEiy
	 wXZyiharY59/zraj9lOVNXWszNJSSeIkGe6jNTGa4TY5Oz7CZs+MWBQtSecK4qbQYnIR9
	 DUEKxk+rR7vfW7tYEb3xDoUfbLU2o1gg93EuVEr4wbpROHVchX27aUGUNTT+5rO8jX2sy
	 MJYlzqnGCtqgxMi5hV2+ojJDiLChoOnUhsiB+11NSmhvkjdFSBa3bZ8atUY6QBT7M+mKr
	 5kUmaW+SttJUV1eCigjy8pvX9V3YOo049dubOm0OjpW7d826cpLmEkEIig2NhKHHVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYLJIAUc;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7965E606E62B
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7965E606E62B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYLJIAUc
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38644aedba1so20184563eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142003; x=1796746803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0d/z19rlJ1V/T1nB9ScP+51Y/xmqU7kitO6fiUzB7Q=;
        b=TYLJIAUc6gLdRFxqUmFq+x99TaZN3VsWDWBuDeZR1aWkD/49BJzz2fI+z4svfRqGe2
         BAwygi3zysvR4CaMCuC5LF8ojI7yACmKCsjEUgtRb4NJKF4AuAlI7Jo45Zn4dNZU+bzr
         DNm43/dMMyTpJgP+dQHdVe7nPDLQcpTdLxUI6sB3o3geKcGKxGf3NgBgR/W3vLdrGoCz
         WJ4TUKqMKDYBJ3P4Gp9ufkiETYCMTcDcVHSaDDallTFvpK4QcSka3xhb4CL1ymllYYWF
         J/G/Wt2FoiF8sR9mdOEONHGUUk3szsCyMwtCmvct7JbIyF9KXRbYGN/3elyNvTfeg5sk
         xqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142003; x=1796746803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I0d/z19rlJ1V/T1nB9ScP+51Y/xmqU7kitO6fiUzB7Q=;
        b=B3ILJ1sdi1l0m1wZjnRxjRNK+uGhwbaXHnItaPKlKI6Bw4DkPMaL1ujq/gSvZxuCwf
         4MfNZzxJFBxp2Cf5H4dEkiKNJCx2FqvzqNXuUrPlQxEPQbIsRU9AiWJ2nrx/KV1aeQqt
         3HmD3zOM3BVRif59GfLWe8cgtrVoRpgPGju2zFq2Dq8GPEaqXjoKP2lgoE611rX/WcPu
         gJN45o40gwRmLUle5Q3PeByBrkxoUQLSzDPVoQa5Xu1gPbjDAeMIbFbCwdVfPljxs8QY
         bt6M/MoIkRTvm6ELNyDJVXAutlnhxGOUJGRdIIoRwqeDHcfwe5kORtOn80bw1/AM0ej4
         SlDg==
X-Forwarded-Encrypted: i=1; AL+hErEr9VE0Qc1RzpYf9vddlxqz1krsRbD3pgBu+5F1PweNAdHhym9hmcqFNgPwb6oHC5XgDP9tqg0FhzIoPvgu0Ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jj+Gs50GkEWsBbX5p08BkqovUbK9hIkJOROovdyWTv5bww1Ea
	so+xjM7fNtuwJ+F/nQfPqgz33fSo2R0ErQq/YnmYX4FDAuvXLAYe8x6O
X-Gm-Gg: AZFdTZecAgx+/VhV4UIAxkbiaMZ30aQZczXWbynApWKRHlu/E5hZXDP5mdVRF5HPSPR
	WQiVZSyC/5LCW2/QPM1vwT5yzCCryKAlZkgDuvojUBza3blFhyDo/BLIaHOE8z5ygPB2IfZKXF+
	aFHxren3DOeBDehD/EVY06GfkqrDyA2EzPcazb8nhsWHaHzduKRIZsHPylj/LC/FrnFhWq9kQ9D
	E5Ppj2uDbiazBjukphEUPY8zg0aCNMqUIMp1vVlG3lfyiKHM62njGgGvS8SCPRb9Wme5f1YHfKb
	tSJuKffa8eDivgATXlqk+hKrVxEqz/l4WTwCsA/nroEZzzaBD9KjTwjPyIR+yIhAGLsy+v7SObF
	mszZV6v7ERyC79F+PDG4hA4l3UK2pHw+fNuKF8ZZGSgasykhh39g3xrs4mnu5Hj4wKtYN5Hs19o
	e0wyshPrMSVA5Ge2aqebTGNvvT55eYiHxAwG3QEfqXCg5JQsSbw9d0WuxOP7gpZZSyLPBUEvd2+
	JYnZW8ejnbzFAm29QXwYALp8dtJI0SfRVbPDjoBmTdMGUvoBtMYaUb9n/PB2YZmRS7Ua23SwfhH
	HNKCzrYngd/1WjTXhBh7iU/ltfIvb3eMBfFTjKmEi2uU+xxSNePN2pZw56l9OE20R19EaEfzDBY
	BNwbXC8I=
X-Received: by 2002:a05:7300:d941:b0:385:4b9:18e9 with SMTP id 5a478bee46e88-3856f94f874mr39197840eec.18.1796142002022;
        Tue, 01 Dec 2026 08:20:02 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:01 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 12/17] rcutorture: Check NMI coverage
Date: Wed,  2 Dec 2026 00:18:10 +0800
Message-ID: <20261201161815.1637481-13-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Periodic statistics use printk continuations and can split across
console lines. Emit a single NMI coverage summary after the perf
events and statistics thread stop and the callback barrier completes.

Require one valid summary followed by SUCCESS from the same flavor.
Return 0 if the requested coverage is present or 4 if it is absent.
Return 1 if the record is invalid or missing, or the run failed.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c                       | 22 ++++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         | 72 +++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8905abe8725e..60c2f4cdccc6 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3468,6 +3468,27 @@ rcu_torture_stats_print(void)
 	writer_gp_snap = writer_gp;
 }
 
+/* Print one complete record after the NMI sources stop and callbacks drain. */
+static void rcu_torture_nmi_coverage_print(void)
+{
+	unsigned long count, samples = 0;
+	unsigned int too_old = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(rcu_torture_nmi_pipe); i++) {
+		count = atomic_long_read(&rcu_torture_nmi_pipe[i]);
+		samples += count;
+		if (i > 1 && count)
+			too_old = 1;
+	}
+	pr_alert("%s%s NMI coverage: reads=%lu samples=%lu too-old=%u calls=%lu callbacks=%lu\n",
+		 torture_type, TORTURE_FLAG,
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_read),
+		 samples, too_old,
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_call),
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_cb));
+}
+
 /*
  * Periodically prints torture statistics, if periodic statistics printing
  * was specified via the stat_interval module parameter.
@@ -4730,6 +4751,7 @@ rcu_torture_cleanup(void)
 	rcu_torture_mem_dump_obj();
 
 	rcu_torture_stats_print();  /* -After- the stats thread is stopped! */
+	rcu_torture_nmi_coverage_print();
 
 	if (err_segs_recorded) {
 		pr_alert("Failure/close-call rcutorture reader segments:\n");
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
new file mode 100755
index 000000000000..8a0e2fbc0660
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
@@ -0,0 +1,72 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
+# Exit codes are 0 for coverage, 1 for failure, and 4 for untested.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+resdir="${1-}"
+mode="${2-both}"
+case "$mode" in
+readers|calls|both) ;;
+*) echo "Usage: $0 resdir [readers|calls|both]" >&2; exit 1 ;;
+esac
+if test -z "$resdir" || test ! -f "$resdir/console.log" ||
+   test ! -r "$resdir/console.log"
+then
+	echo "FAIL: unreadable console.log in $resdir" >&2
+	exit 1
+fi
+
+LC_ALL=C awk -v mode="$mode" '
+function fail(message) { print "FAIL: " message; exit 1 }
+function skip(message) { print "SKIP: " message; exit 4 }
+{
+	sub(/\r$/, "")
+	sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
+	sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
+}
+/printk messages dropped/ { dropped = 1 }
+/^[^[:space:]]+-torture:[[:space:]]+NMI coverage:([[:space:]]|$)/ {
+	if (++summaries != 1 || results || NF != 8 ||
+	    $4 !~ /^reads=(0|[1-9][0-9]*)$/ ||
+	    $5 !~ /^samples=(0|[1-9][0-9]*)$/ ||
+	    $6 !~ /^too-old=[01]$/ ||
+	    $7 !~ /^calls=(0|[1-9][0-9]*)$/ ||
+	    $8 !~ /^callbacks=(0|[1-9][0-9]*)$/) {
+		malformed = 1
+		next
+	}
+	flavor = $1
+	reads = substr($4, 7)
+	samples = substr($5, 9)
+	too_old = ($6 == "too-old=1")
+	calls = substr($7, 7)
+	callbacks = substr($8, 11)
+}
+/^[^[:space:]]+-torture:(---)?[[:space:]]+End of test:/ {
+	result_flavor = $1
+	sub(/---$/, "", result_flavor)
+	if (++results != 1 || result_flavor != flavor || $5 !~ /^SUCCESS:?$/)
+		bad_result = 1
+}
+END {
+	if (dropped) fail("console reports dropped printk messages")
+	if (!summaries) fail("missing final NMI coverage summary")
+	if (malformed) fail("invalid, duplicate or misplaced NMI coverage summary")
+	if (bad_result || !results) fail("missing matching successful test completion")
+	if (too_old) fail("NMI reader observed a too-old object")
+	# Compare decimal strings exactly, including counts beyond awk precision.
+	if (length(samples) > length(reads) ||
+	    (length(samples) == length(reads) && "n" samples > "n" reads))
+		fail("NMI object samples exceed reader count")
+	if (mode != "readers" && "n" calls != "n" callbacks)
+		fail("NMI callback count differs after cleanup")
+	if (mode != "calls" && samples == "0")
+		skip("no protected object sampled from NMI")
+	if (mode != "readers" && calls == "0")
+		skip("no callback submitted from NMI")
+	printf "PASS: NMI reads=%s object-samples=%s calls=%s callbacks=%s\n", \
+		reads, samples, calls, callbacks
+}' < "$resdir/console.log"
-- 
2.43.0

