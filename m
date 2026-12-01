Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142010;
	b=1A5dnWHqGhVUIueqotx7VFdx26nepqSYIaprTe07MRPF+Gby3L6LTSRI/nr00dg/WbZ7
	 pN2R6zFLpD7uTFa6/oOeZ9EhTGmRwaxEejo3K6+M4ic5DZulbtMg0YkLPDDavTSLYZEMY
	 d2B0I8a94LxQxCUwQ88XqpzuP7wUcyBqETz9IrkBZa7oqiqn1ZRasY1JtvOmVoWqWzL7D
	 coR0MhSDj8iBYtWgpW4Umq1iYPN/FQEtfp10oFbqYT9aqL6HaiZal0sl1yeiv70cqy4oC
	 Ij7khxf4ceO9OuJGRO0GPcaY1LIdZ1WMenbeOypl9o3dXZhqCDl/+bp8+uBkuJm+c8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
	b=1iB13Wn2VxpnwL0OjxK/rkySctOV08xAwHbehiG6jPz2FuYDnBxnbilvdD3Jbd/tPOFe
	 DW/yY9GxCb5t5b0akX4NACtmYb64TBSoskOYFizpSP9PH8IOxVX9qdbArSb1Mci0dkt8V
	 Zo+rbMtpb+rHBphWp9S+mV3jqmLhuN+RXb/u3445o/4691UG/p5f0i7kSlq8LDVZOwqS5
	 Fr9EkkGP/qXrZNE/jlXvuMuLssZbnGnIqi1Wi+q+C9DDvsAyObf4CE9TekYpfIc018LCj
	 aStyyGWMUvyS29kBoSHctNKcKWwohCV61rQ0oD3ahe7jQ8rfoMfcsDnMkY+zExlnBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT4PYsMa;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1169160A262E
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1169160A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT4PYsMa
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso16583471eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142009; x=1796746809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
        b=AT4PYsMaDmB/m5U6nBrba7KDXzjPtPsgruX9buvh5YMKgvZWYi+Oqn4L4Xmjn9RIMP
         i4OPEb1LdFQ2MEi0iduL/RCA8dzcu9I2SrkXhfyuKrFm1ui5Fg5uxkKTp9QunbC36xmw
         afpmectaLYmvADa+KjKQmlyPXguRsYSv5mO8JgrWEuSB0GxGPGs8CALvsx90MpQwLXvR
         fl1USG/KkhSjQp1VxxFqbiCm3hrFkZI874X5Xx4U9m1/myazyxL6+29Az3fyoPY/hRqK
         6djfyNig+XqIIUhOryBzK1GDmxw45C8nIGpxuz3FNjZQavs0eYx6cz1O+ekQOLf2qxYS
         aQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142009; x=1796746809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
        b=AnrCigNVWAUJCTmx+1vrz8DMR669CPQ6OYhG2ryaWBlwjTyhtvGFWlwB/F+tPCg+TG
         Aec6FoLa0ztDaTOKzjpAbZXE57+wZIw4+bn+h2YsAAYlPKXJunfGIQlBp5XHA2NfLxAg
         IvPEFxwdqqYtI2NKWoCwMyj5ZcunM4w4Gn6HE0VpQpFVPtWGDkWPl9dprggFlX1ApHuf
         Zttv41aJFAhH9w0XS7kBT0TMTfbFP5mtCzh7g5UTpGrGTWCDBc1Zw7KfT9LPOzwE0Nus
         BYklsFAcP1Lu9A+hwRV+5pHfnxbBzrnP7di401W1/uf4b7vnODFCkQs4sclhQMKV9ckI
         CQFw==
X-Forwarded-Encrypted: i=1; AL+hErFQLxspeFHcwo58t8FzQj4BJBAb6Jya2vg53HoHTP2ytV4VosWZ24gBT1/0KWmBjgpDf4jpSqmPuVKfcMzRuMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fNGLsyR7C0mX/31Lh1f/UiE4nTMRxeqG/126MX5XIBIG5Negq
	IWY8/yrqHNwoOKERXK/xXI/tCsQNTkv99Em/OJ5r/wKjPQ0XGy91Uh4S
X-Gm-Gg: AZFdTZdLLMHxJcLBA/oWmapcDFOYGLmRQIeEYw9UujSVtdD1KnhWET8F1ojfQUwmI2F
	0JE1u7SbQk03KCb+t8heJ2wD+h0C9VZS7o8boLaoD+hhpZZslYY91xEijur+fs1SU/ByMx82izR
	MvE1E/t2Jgrq3X5VJoNV0bxK/5qoIRy0SCuJO2DSIT0PFOU83pV4uQdXOne36CXoC5Hj8eMhcNu
	4lT3JRWvypjB70yrx65tefI1Rl9SqBHzTwYGeGOnko0vsSYGMYwK8OO6e8+6020WEYIpk78pOVf
	UHF1LnkIQAcP0C1aviO3o2MTUqKACeItIG7TdYTHIYp9GESd+6CDz/VNUoCrUhc+y7l6Q4CxKm/
	vnWZCBnQj9NvoyEhNIPIQDrh94n9h0DU5ekPeEzyeUPsQNHYN7yg20kkgkPlsZ5ggQGwvOSzhor
	3jnpTd0E/yskKifzgq3Oo+OQo9BP+o5hsB6xO3zr3EJVrJlbOMwHk/L8CbxHCJp+f4LXsSKuZif
	fTLRiXbZDf5yTPSAyO+rcA3DZSmufXQPkAWa9Lt2/zEkPBAzAF9c/vWCEWqjLqv+2nwTzcjCBJ0
	YcTFUxlGkJeCfJEeE1HeZde5kII7TQgxOXfOY8DswMssVVSYlEn+zaN7pD5godiPI35r8Oh2E4g
	X46jWQ1w=
X-Received: by 2002:a05:7301:619a:10b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387174371d0mr4525207eec.41.1796142008509;
        Tue, 01 Dec 2026 08:20:08 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:08 -0800 (PST)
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
Subject: [PATCH 13/17] rcutorture: Test NMI coverage result classification
Date: Wed,  2 Dec 2026 00:18:11 +0800
Message-ID: <20261201161815.1637481-14-kunwu.chan@gmail.com>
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

Verify the NMI checker in readers, calls and both modes.  Cover
unexercised paths, readers that did not sample an object, too-old object
samples and callback counts that disagree after cleanup.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 000000000000..5a3acea8c60b
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,80 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Exercise the NMI coverage checker, including untested and broken cases.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+bindir="$(dirname "$0")"
+t="$(mktemp -d "${TMPDIR-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf "$t"' EXIT
+nfailed=0
+ntested=0
+
+check () {
+	local name="$1" expected="$2" mode="$3" actual
+	ntested=$((ntested + 1))
+	cat > "$t/console.log"
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" > "$t/output" 2>&1
+	actual=$?
+	if test "$actual" -ne "$expected"
+	then
+		echo "FAIL: $name returned $actual, expected $expected"
+		cat "$t/output"
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check covered 0 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-nmi 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only-not-readers 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only-not-callbacks 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-object-sample 4 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only 0 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only 0 calls <<'EOF'
+rcu-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check too-old 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check too-old-in-calls-mode 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback-without-readers 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-callback 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+if test "$nfailed" -ne 0
+then
+	exit 1
+fi
+echo "PASS: $ntested NMI coverage checker cases"
-- 
2.43.0

