Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141954;
	b=zM1w66GuD66A4xDYri0Z2c4jGYR9zc0V7VM6B2Jytz6097ANOmGhF4oiBEjekq/EpDjq
	 NzIc1me6x+KYcGCRw3dX7B88/USKTBfjOVvMyhlYczZ200D/QMvjY1fkEy8C1A28OwCoE
	 2eURaufromQ/AvhleeX/yHcej/Hz72UdMfkjWKhj8v98jvnEtukxAOZBAk7mDetdtNV2N
	 8nVFzGC+kD7PG1HkELL5KmWAIMLkFA49mJ2bClkcsT/N7uV+ELaulOrddqmU4EQYa/567
	 T/vAlOBoeRJU1j5YfWh7xfGmWZMnfvJswgF4KBj+Ka81/Zy4n26urvFwW3SeON0W9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
	b=k2FycLr8uzMXy1rodC4Twd9o07hTyJGBJUO19dbM+5NDbAry8izTQFnCWI0SeSuHaITc
	 3rWaemZkx8r9aWqrZpC1Gtw0THYdV3FJ8NO+vOMN9/kD305eNDHeeNGcrfi2FcBzv+18R
	 8/I27xYi/0kTG0HSZaZW35ZPsFOCiDZwbbQHB3PxZ0MUE4/tIjXmyQZ9SR1UR/KTgmbWm
	 t4CHeMh1yD2SZJXO2oNl9UlEacyFk4lpK5bExLCIRvy2dP9Ip6/zWPfxtI1wsHKDQ3kEc
	 2k1j7ld3OT62L9sbVLVAtk6i2dVJ/oi7Mk8ZPYKevPnu7AxKtjCIOqP0AkZhUw7kjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOqTrhJJ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBFE60A2613
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBFE60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOqTrhJJ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so22415120eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141953; x=1796746753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
        b=EOqTrhJJUyaZVeZSarZXjrf50sSvgQrybSUDdKqKbCfB9Amw9WFMxbAQ96cGcedw1I
         RqgMJYpTr60bd3CHYS3KarWCTbZjOefz202xtQZBiOcTV9w/5u+SXIPh0fddJn3Yk/mZ
         cAN8hwvQ7sOylXpKyjNoTBB6YWKteK+heWcwdMnSn+xNIS8OcmTVx6qAmI9eTV4iqU2T
         51cahnrL3jERKyiQaAcLZQSy8NRr2zlEwF7K3+n0kbsxqyR/Yrz92owRU0NDLy1H26PQ
         gJm+IiZHUzpkeeweTpzuIu7B8SfUxlLZHdLDrcANzr44OSnjB1lQSvI6DmS0USvHurqJ
         T/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141953; x=1796746753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
        b=FwTu5tk7g7bQcMnwd877bRejwhC5+bg05/5ZcPJfrz1/X8z5givMZP0rEoy+hn7Lxm
         sZw/VpOFUoy/F1OzmDtZyZedZDj+I9Wk7MxDtI0MSBeoll29Y6rmLs1ww/BJyYPud1or
         7BVFLy0Uy14RzMRrM/oNroAEoOHAsB8x18zHmRSlPC7yMD0M2vRAxR3VX+eBUpyCTx6L
         sgDg4palMdAOhQWLE2nXQOyyjt8DdmlvFKb3ul0aJl1Z3+etE+2X/QzB/g0MgF0aoT5j
         jJA/0gHb2D4zHY+rgdFDdhDHzbLW8rWxnY58AnN7M8jWWAYT5lKZHJhVA2J7Oo3fFAhY
         V7Iw==
X-Forwarded-Encrypted: i=1; AL+hErEHv7VLsMZiJhNH2npkNQwbITgO3ux+YnkJdsRBoooDhFoso9hITBtoiNwKyBf6Cv6yA12Ki7Fo03+iur151YE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WIKu32D53H53hL4QSOLnIDtz0L9ONCsKCVmo3BST4mJStwC2V
	nbu3N+4zmjkBGOheYsKDG5HyEnqLiuKiYShBc5ReEJr0/MToI+4L27ky
X-Gm-Gg: AZFdTZfRGi4ioVuw13oy3Scyk0CfQGZTeaq6iYFlmi3zndq7OQTxEajpS0sJch+t1B+
	wfsyQKZmP/1RYxq794O0rDjLr92jsqapAeatm3VrI+ffyHKnwcpT96AYwtWJhQc5yU4oUZP82yb
	61gMhEkS8en8g5qeJeFyDWf84xCKpH1mFm2Sd6sF30uPymDAc8BX2r9C/YsBD+I04uCt6I8hgEH
	pRGunR976/vbwxG9jdDOV788zi0nh5bXJd5q+XKXHfVmmlFig0ulGmDI+ixfNRMgkVKo/lu9Ajj
	vl3AWy7s5QuEGlGhuH1AIx5MqboRKoB3vXWY1tszqKBPHqjx6qOZs+eVXNTmBF10fUBINYsGGFR
	yiY0mcMSIm4z2aTwLq+toIJrx5j0gGwz/yDuiapN7IPT2OIJEi3A/fCXnwfuILPmlEEA0RwnsFL
	z0Biq/1//pIpfn9lYbLvgQ3cpGQc3uhbRDy/DCGbO2tqkcktX3OeHDBbweUrhvW18bgC5SGP+DI
	1nTDrc/z2t5/HaH/UBrUHJwKYk6OO6qXQ/nAGbUz+lfIWkLGv/L7onGoEF3cenKf3lmbt8mkzOy
	Wa3WoUnPuw3M0C5vaTiFqI1sV3Q++FdoLNwKuI8rORR6k1hQRcpU9QwWmWMLCl84aM1X/F7cT2Z
	NZYrIDfw=
X-Received: by 2002:a05:7300:2301:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-3856c0c9403mr53237292eec.1.1796141952505;
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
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
Subject: [PATCH 05/17] rcutorture: Add selftests for console writer progress
Date: Wed,  2 Dec 2026 00:18:03 +0800
Message-ID: <20261201161815.1637481-6-kunwu.chan@gmail.com>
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

Cover legacy writer-progress detection in parse-console.sh before
changing how it compares or interprets counters.

Require each parser invocation to exit successfully, then check the
diagnostic generated for that case.  Clear any previous diagnostic so a
reused result directory cannot supply a stale expected failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
new file mode 100755
index 000000000000..bc51b598291c
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -0,0 +1,72 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Check writer progress through parse-console.sh and its diagnostic files.
+# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+set -u
+
+bindir="$(cd -- "$(dirname -- "$0")" && pwd)"
+parser="${1:-$bindir/parse-console.sh}"
+if test "$#" -gt 1
+then
+	t="$2"
+	mkdir -p "$t"
+else
+	t="$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
+	trap 'rm -rf "$t"' EXIT
+fi
+mkdir -p "$t/tmp"
+t="$(cd -- "$t" && pwd)"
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
+	local dir="$t/$name"
+
+	mkdir -p "$dir"
+	cat > "$dir/console.log"
+	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log"
+	rm -f -- "$dir/console.log.diags" || exit 1
+	# The parser reports these console failures through its diagnostics.
+	TORTURE_SUITE=rcu LC_ALL=C TMPDIR="$t/tmp" PATH="$bindir:$PATH" \
+		bash "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
+	status=$?
+	printf '%s\n' "$status" > "$dir/exit-status"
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

