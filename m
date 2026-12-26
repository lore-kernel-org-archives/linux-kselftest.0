Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278526;
	b=qfQ1PVyvlsSocmo6/hNYJIZKXcYNdii3QF97V9Xq0HJ4bPLGbxTPb7lPSjkBOIE+1vQ1
	 nxKOiOE5HF9F4yaxhy3tiOyrkYrciD6EVt1pxItUK5kp1hLz+6Vr8tzTwBkUlHnIH7umO
	 uNrDd5utEXUYVGKFSSfpWzvvyRk7YLC2FN7yx/qbOXLW8VqD23ybATQ/9F8bcXAn7NI/U
	 8PiIq3PJkSUnwR4rwn2WqEhnCR/LC42EhuIrAcbVSNlGh5oMq/QZyGGGBMYCrDvlroRpL
	 MIWBzdaWv0dhUqAotenn3UTtqKMbfdAyhjkRmrjoAowjldbBkhUHqTy9aZX/qfZLKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
	b=qtcD3Pcz3cX3S9oj+wxubjjfKjJt/oBqSqm/AkOVxkzBvnQE926ntU0Prk7/0L7uJy9P
	 O7eSixVCYiyTEU132KW+Ab8wD+xJ31lH5vpvoBPU/wCe6zo6moYipSmNydFl6p2DeFwSn
	 dbp5fgMg4uWt81H6PS1J4sCkJtrQeEHwHAvJabcywBYTKcbP8XC3xWzS5DZiSabh0/b2x
	 ZF/MgHMvSZPRN7zzjgSCtddVRa+f0o/gMocqXa5lvSlFSjheDCgrRPCK6kUSZfFC2bYnJ
	 V37mG7duHfbmBqQkBzTZUF8h9PTLb6ftGYicpn2IC9q8vsrASJ04KZrKi6SZcLG3FJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35717606A327
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35717606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f723cd65f8so18156135ad.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278525; x=1798883325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=lV2nUAYVHVgGl8yq1k+KdgXJFX8I12wmojAVESMv9ccRmZOWrclEYVjsMCOZw3R1Vx
         mh05qXj8MXAEyLfO7RwaE23kF7ShvxJk71UiexK27dlQWp1Kk96pbte5VhtyMysCvfRM
         l1ZMQGHN+t/1V8UVtRC6EaxxCPPlNGagkN/Q5TmU/XLdlzc7uYsMRNOx0pomabn6yoju
         OOCbUConKWdHD3Hl2Dz6XxlwF55gJoyB7S27ef+z1XrlhhK23YFy3fCVONVCnUrn109v
         +dW7EduVGu7K073yiHrBF6hOcHqocNoukXUlnnbrJKWYSlfKkzGG3RE5EmHlJ1XRidun
         wrfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278525; x=1798883325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=P6Pvd9SuU4cq6RWrthbi3o+dbHk+owreHkljAQLAdAArc7Q15b9EtOox6y9wjcr2ts
         X9lA4sCI1+5w+F7Gtfnw3F784n1UaWH8CD+i89p06wpUbPdho/7Bn++cTFuWPLm5LqjE
         IoiiLYmDU6HRofVuOsxSLMwu7ISOb4cJU3WqIipcpiWmFOcxWKTjy4JEm/VCtRi5gudA
         4EDxiJJ7asiFQgI9D/GerfTKzQC5Rz7Q6lelrZOfMm1C5Fi2x3ZnkdJTrzg8W/zF0uLG
         1zBVGgGrFuIsl7mZVXrapVFHvEcL3+ZBwjda8TSkm84AaMjwx8U3RTRj6Xmf0pizvj6o
         HJ6g==
X-Forwarded-Encrypted: i=1; AL+hErHZWNcpsfBveIRZpr2S6ciIqD1mxs10KGrRG0umQWp9iKZ+G54sNLhe7xDVCR4rLsNYhvH5QSsS31eMn40Kmbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uExYe/2lfvQFOKXRc/EySbiDduHVAh2RnXZyJZa0Navoa+S94nv
	/7HA8rRlh53EJD+mNjzFpmL+UotbgQnacWFKiZ2+S9I6xRgIPAYUDiyg
X-Gm-Gg: AZFdTZdxpR3+W3+teZgAQhhuj9h5yIIa7Y6mx+d0dOzAncxhpq7kPZ3cWYUdYM5PqjQ
	Pet3MaUv7PmVg+j56EP4nMwcXorKXQjxQSxj9EW1HJBIM6ZI5vO38eNTJPt07/c44+XQxESTZ9u
	ctF55OoBLFerMNGxh/PvMuMXrHJkfSVUIbjRBjBkDJyyFCrspHzyFqM3hwy3+AzCdcNjNCSVqgP
	OHllTkn//sdk/KXUB4b5rnOI51apo47gXcClwX/w4ugEblZdTu6s9bHYD/bb/N9fpRzmKcUKVWq
	h61JV3ygeQO/rD+BJrf3fVizCNOzo7QrfqpskdzRl1JTQHyMEiiOqYDF672aPl3ykO8VG4Mr0U0
	0YcCXH9UqoOFhj7UPqD2WTW/Xyye4vcfojY7BZD///cQN/8ZUGtxat98RqD8Z/h7KavIn/VvC7X
	nb20I3812G8IZoYbh0sCFfoRBATJ2zN89IoeYXsZBVJ9F+bEEt0lsiCe3dRTS0/u9waCjcCw5cl
	E/1bGkAPIjBGhsdHJw5u8owgbP5FPdXcbfesNvd1Eu623IjwcK1abrR5e0xPhMUUYxuk/l7+lGq
	9Jf7sE2gsaK+9x1L/Ug81jGAF9Sl6V7Gphkd//OvleuEpX1ANyAMAYOAyHS3m8BFIE328jDqnhM
	s1UhKHRBKcg2TuHbSPQgBFYoKEhiZJBRamMOjKAPnIv1OOyPBYIvEN3tbdfVrScVC5w==
X-Received: by 2002:a17:902:ec8e:b0:2e9:57bb:72df with SMTP id d9443c01a7336-2f7659c80fbmr96443185ad.28.1798278525553;
        Sat, 26 Dec 2026 01:48:45 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:44 -0800 (PST)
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
Subject: [PATCH v3 06/17] rcutorture: Compare console version counters exactly
Date: Sat, 26 Dec 2026 17:47:54 +0800
Message-ID: <20261226094805.1081268-4-kunwu.chan@gmail.com>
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

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter. Reject a missing final version before comparing it with
zero, so a truncated line cannot look like a stall.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Report BAD SEQ instead of GP HANG when a zero version is followed
    by a truncated version field. Add a regression test.

 .../bin/parse-console-progress-test.sh        | 16 ++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 22 ++++++++++++++++---
 2 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index d230410764525..0b500b2ae4bfc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -81,5 +81,21 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Adjacent integers across awk's double-precision boundary.
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
+)
+check legacy-truncated-version fail 'BAD SEQ' < <(
+	stats 0 ''
+	printf 'srcud-torture: rtc: ffff888012345678 ver: \n'
+)
+check digit-growth-progress pass < <(stats 9 ''; stats 10 '')
+check large-version-regression fail 'BAD SEQ' < <(
+	stats 18446744073709551615 'wgps: 1'
+	stats 18446744073709551614 'wgps: 2'
+)
+
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index be1e943ca4d51..22e9a3cdef5cc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,40 @@ then
 	sed -e 's/^(initramfs)[^]]*] //' -e 's/^\[[^]]*] //' |
 	sed -e 's/^.*ver: //' |
 	awk '
+	# Compare decimal counters exactly.
+	function countcmp(a, b) {
+		sub(/^0+/, "", a);
+		sub(/^0+/, "", b);
+		if (length(a) != length(b))
+			return length(a) > length(b) ? 1 : -1;
+		if ("x" a == "x" b)
+			return 0;
+		return "x" a > "x" b ? 1 : -1;
+	}
+
 	BEGIN	{
 		ver = 0;
 		badseq = 0;
 		}
 
 		{
-		if (!badseq && ($1 + 0 != $1 || $1 <= ver)) {
+		sub(/\r$/, "");
+		vcmp = countcmp($1, ver);
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
-		ver = $1
+		ver = $1;
 		}
 
 	END	{
 		if (badseq) {
-			if (badseqno1 == badseqno2 && badseqno2 == ver)
+			if (!badseq_invalid && ver ~ /^[0-9]+$/ &&
+			    countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0
