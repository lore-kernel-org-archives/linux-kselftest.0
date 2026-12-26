Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278520;
	b=npx9aBRBtqNPPGXMEmQLNGK4bxcNY+2N6eEY5GEUqOednxSHTEf5v3I+sAk+GQxmRsBX
	 oyPHLv4bBR+D7TptlU+YJXa9fEuVt6HFVTw+zEquK4co2saMDJwWm1tsh5E6CoIsVXPxc
	 fZV09sUM78d/0DlVImz1wj0ewrJKn0UvT/cMbzXhRHPAKqf1ij8NrA1Hbe5CHRU+pCPSS
	 OrQvCj93EL53PVMfUhEmna6hfY77ZERiFNId0+QKtkUxEa8V65l1+Uc8lk0XqablMEWpA
	 2/9zB1o8h2gfghnU7wlrd5JvMdz9oy9VWvi6dvd4ZISKWGSMuv2nSBkYMLuikUpTi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPOg7v1fzrOJQ5FqD7lynFAeNlaCVcDj6IAkJzq3KOs=;
	b=BspVQ+nNaR03qnb1yvKCamO/E/IgbwKGR9Vtxeb77wSaW07hAzp106vyDakWQ0daA+4K
	 Poze7bffhwkKqZBVALFCEIWZIqVn59e74OMMf6zgHVuLU6cTb8qTsU8HjWVDgBtJFJ1rq
	 MgOG91V5cOGyL8A9t0FjZ6qQhWfBwIS0XxyqRHr2NHjC/S7/uKcmK2trzhfoNb97VysO8
	 vM5v9VGwfSlWMPi8XqQujiwOqMr52sUtw9ouoPddhMOw2+aLC32Jj46iBknnATgPPTnHp
	 FFHsXHepdxzSu6hFbQin9MDoqyUaUUSyy+NXxjZ80B8nJubD0IpCOAWJAosbIUaFn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB0fqOUR;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEE4606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB0fqOUR
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f723cd65f8so18155975ad.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278518; x=1798883318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPOg7v1fzrOJQ5FqD7lynFAeNlaCVcDj6IAkJzq3KOs=;
        b=wB0fqOURYWXhswwt3dskHzzcsg63H89N/Zp3ucVZkZR6mYiByEYg8rS5RjEKmf5ZxI
         I04UzzO/TDfVdAuPLl/11f+mOxYXyI7ye/Rad2gSpgRb/7A+VTFLjdILqk9O2Qvp4Z/e
         BL98LD9Fspu9jXBxsPulxKXpVGNs+vSxhaErJQdqZjTFTv4SFvGUrCRPxGS73iYfC478
         rEXmvrsZG5gtlr/l8lGQRAG44Uh0CbOdNgBW3ZIfPjyC0+PbEIpx7ktnh7vS/2LC4MAz
         8mKC6Er2g9/Xhe1MOTwxbSvXvXD8Z13x8neT1+hgHGpfVJZBZ9LhdMaWZU3XSH1kmYlN
         6dIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278518; x=1798883318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPOg7v1fzrOJQ5FqD7lynFAeNlaCVcDj6IAkJzq3KOs=;
        b=RAtX81enLz9yzUcRMxtuokN6JuQgYToditCsEz8QO4M5NZ2YvVWOHu6PGoO7BupTGP
         /dEtL51xCcfqzSozt7K0mZkCi+ahDt2FwLfJP5KbKfRZZhaxZTOvqvnKVFEbT0MHsdq3
         kQv7B+7a2+dxWox1MY/ffG85bhdlwWzyCH3MTUjCnrdTttOhOOXNoGvmjyU+2WcRqZWd
         /tx9cQpOXw/cWl4FUy6Vrk0aQ8xY7ie87s6r5DHT3sLUFlGJcMrRRzGoKkB3H3AB660I
         HeV1BzBf+zVzPWsk73xeCbSseDvo+InHjWS+F+ugc9sujaVpr8x8XQ2oMXf3SFtUb8Iw
         MQ1Q==
X-Forwarded-Encrypted: i=1; AL+hErGwjXA5454A111+UZJkiMB+BNnlAnFYHiF07IxpnF/sncDnowq1JVXNnVCNJYzM1VctTH3Rm6CI+Wt+6PAgArg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnRZUdL6wcjTwaXz1hFcYXRk0uAW6KqpGlCt8no5TZyXxkxbvU
	yv3MA5J3aQa7oO0+iEkzRu1ukBzBqEShgqbAnrCb+HuwIwLvx4Bppr0G
X-Gm-Gg: AZFdTZdPBz6rQigoKfyBTSKYM+lqMYAItJzeDHiGjGLuBpBLwwyoFlsf7DMvu5+q134
	IaAOTGKrcOH2u162LeF4xuB3ymyxsXL7zxs/LbMQoCRWEpcT9n//T/apppUU3TzS0gBypUGJZ37
	8ch2i4+DzZfEsbTc9EIEFDhEuDsKs0KL08Q3hjNYqQVnGA7WrX9rKZip5K/hiz28VxMMJ9hoS+N
	Ne1dFa5zfzdGGspuSowSvDq91+gCLu2P1tuBi0jmH61azsSoR310sW1qoibAohhQiKWk++zq0Rj
	sow8dk+YqxsbC9cB6F0AL46pf7Hl9WynshlmqfJlaNoV8EZVmkiDS5aSklp+taLT7Wa6VdQafsB
	Xs/CmTddz//6tJxD4etw7GkQKCPLJV/PCfmkV1KgH7ZHYRoGzz6kJZUuhi4KSuPsU0UXmG64jSq
	o/ULwicXdqLHIJyCFtkAPMskHfESarvZ28RBPZyjtd1Bj6dpGpVaGexnCHnTpN47i2JlJQi3Toc
	s81lvD6+exWNlyuDl0aYXTYqwfnRjekWIioI1qms//5DRK4R45UA0cN2lEsYRcDdW1eKfwYoGjV
	HaOds7faWveed9L1w6xeF4JW4fwfgf5g1qxyLmhEWJI5Iznu5wYY/OH6+b+HvUGbJoBqU9Fwbmr
	xnWZXCyOavWYriIBIflyXjCaEl7qW2YU4oN9s3Z7fiLWkCHYjA5mieHj6odaF/XD2NBkqH8IF3b
	rYq+jc26jMLw==
X-Received: by 2002:a17:903:4584:b0:2f7:27b3:2c27 with SMTP id d9443c01a7336-2f772280507mr96565315ad.35.1798278518405;
        Sat, 26 Dec 2026 01:48:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:38 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 05/17] rcutorture: Add selftests for console writer progress
Date: Sat, 26 Dec 2026 17:47:53 +0800
Message-ID: <20261226094805.1081268-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Generate synthetic writer statistics and run parse-console.sh on them
to cover its legacy progress checks before changing how it interprets
the counters.

Resolve the requested parser before changing directories or adding
the test scripts to PATH. Run each test in a fresh directory to avoid
stale diagnostics. Pass relative paths to parse-console.sh so result
directories with spaces work.

Require successful parser execution before checking its diagnostics.
Stop if the test cannot create a required directory or input file.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Resolve the selected parser before changing PATH or directories.
  - Handle an empty TMPDIR or one starting with a dash. Clean up the
    temporary directory even if cd fails.

Changes in v2
  - Use a fresh directory for each run to isolate its diagnostics.
  - Pass relative paths to the parser so result directories with
    spaces work. Stop if setup or fixture writes fail.

 .../bin/parse-console-progress-test.sh        | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
new file mode 100755
index 0000000000000..d230410764525
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -0,0 +1,85 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Generate synthetic console logs and run parse-console.sh on each one.
+# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
+# If a result directory is given, keep each run in a new subdirectory.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+set -u
+
+bindir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)" || exit 1
+parser="${1:-$bindir/parse-console.sh}"
+if ! test -f "$parser"
+then
+	parser="$(type -P -- "$parser" || PATH="$bindir" type -P -- "$parser")" || exit 1
+fi
+case "$parser" in
+/*) ;;
+*) parser="$PWD/$parser" ;;
+esac
+if test "$#" -gt 1
+then
+	mkdir -p -- "$2" || exit 1
+	t="$(mktemp -d -- "$2/parse-console-progress-test.XXXXXX")" || exit 1
+else
+	t="$(mktemp -d -- "${TMPDIR:-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
+	trap 'rm -rf -- "$t"' EXIT
+fi
+CDPATH= cd -- "$t" || exit 1
+t=$PWD
+mkdir -- tmp || exit 1
+if test "$#" -gt 1
+then
+	printf '# Results: %s\n' "$t"
+fi
+nchecks=0
+nfailed=0
+
+stats () {
+	printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle: 0 %s\n' \
+		"${3:-5.000000}" "$1" "$2"
+}
+
+check () {
+	local name="$1" expected="$2" pattern="${3:-.}" actual status
+	local dir="$name"
+
+	mkdir -- "$dir" || exit 1
+	cat > "$dir/console.log" || exit 1
+	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log" || exit 1
+	# The parser reports these console failures through its diagnostics.
+	TORTURE_SUITE=rcu LC_ALL=C TMPDIR=tmp PATH="$bindir:$PATH" \
+		bash -- "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
+	status=$?
+	printf '%s\n' "$status" > "$dir/exit-status" || exit 1
+	actual=pass
+	if test -s "$dir/console.log.diags"
+	then
+		actual=fail
+	fi
+	nchecks=$((nchecks + 1))
+	if test "$status" -eq 0 && test "$actual" = "$expected" &&
+	   { test "$expected" = pass || grep -Eq "$pattern" "$dir/console.log.diags"; }
+	then
+		echo "ok $nchecks - $name"
+	else
+		echo "not ok $nchecks - $name (parser exit $status, $actual, expected $expected)"
+		cat "$dir/output"
+		if test -f "$dir/console.log.diags"
+		then
+			cat "$dir/console.log.diags"
+		fi
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check legacy-progress pass < <(stats 106 ''; stats 107 '')
+check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
+check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
+check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
+check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
+
+echo "1..$nchecks"
+test "$nfailed" -eq 0
-- 
2.43.0
