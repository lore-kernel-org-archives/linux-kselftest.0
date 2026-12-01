Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141961;
	b=zHodUasPO8J83DZUOTyrgUdcEw7gRqaxn9pKf95RhdfDwTh3TA07eVlSHH3P9KW7uxh/
	 jZ3aDh4cmnNtOPnBEkXZwaT+iVKrgbmhtqxRYyho5RFDgxKKQBOIy0Q8N/FytFSRv03NG
	 S5svSb7CweMSpuKBp2RlXyfjymBnm6aFtDpljq8P6GflMDh4CedO3Y+svEigjMWMC9vF+
	 /z3kb/aQZoYzYVOkj4nfmL//0Tn0W/FiaBsDFr36ZZYkLZ8YMK/X6HTgPbKBnqEFurOaL
	 DS5pDi5xANAUUdBD/+aRPLegI6aqeuUS4REJ1wnNEZsY5KTrzDZNi1P9XBF2RixI87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWsiQ1yhrvT2COBtR5fiTdAPJun6bTU0uqVrrRekva4=;
	b=s2z5nz6cuYW9LNJ0pSXeToIpDX0wTmG3PEYsrLROPOJnFrIWrwZ4ivYmsW+IxdEEXgye
	 zbILJwYsVtqHDgunQn6+qviC/FUa9Q9qzdeyZ2JUxHFgRmGEmOKKCHMO6A7W+gmXBQa4V
	 0m0i7ec6qEcQTw1esV8mbB8nIlMlCPFqb/TbbuuZNkK0FDbN6745iCvx7uV6WGYXEgBpf
	 G1IWnTOtxdaMifaKwuJFvHzp1qLHbigSPcPDJaiG97Eqni+yuQHJHdaAlQAdZbfex1/wQ
	 CycS9FeZlgdnGhKihRuJMArkjOLLIrilgv17A1Ymcn5fi+knHT7KB4IadAuvNnrWf1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaHxO0Fd;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E599606A688
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E599606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaHxO0Fd
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so1301978eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141960; x=1796746760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWsiQ1yhrvT2COBtR5fiTdAPJun6bTU0uqVrrRekva4=;
        b=CaHxO0Fd80Qpi0Yk22t5D1szOPtb5Bl2KW5gMuMqTuseMJ1No+CuTjzoOUW8Ypo+Cd
         gQHOAQwFXreLRVkEB8jqqC2+ODSwNSqRq/A6/iu4Lli3p/b7I4Um2E6mkOq3mBGQP2aj
         WQeV+k8ZxLodvikeDSYP72MNLGWQaZqqBblnhEjJ5/Qpzj4TC+hPCoQBeQNpVskFXNYy
         UVuTXlzYUfySZgQx33nl6rD2bEDdqPaEn48NYkGnWHJw5EsJ8BfMh+tzYqAL2/Sy33eR
         CtLMAijCjP611c7qvFr8WDXiVdaSqBkgEBKzafZy6RsGXobHGsDmg8aNVXikSeF0zjMV
         JhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141960; x=1796746760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWsiQ1yhrvT2COBtR5fiTdAPJun6bTU0uqVrrRekva4=;
        b=Mmx+j2DhiXmCqsjw7wFyFNRkJiBXAjXVP724QYjXrItlCrXLAqaaR40OWlQDO6fEm2
         PQskw2AiIwmKOvu6LPRxTDvSWR9HkLPw4FDlCbcDFL8HnlH0OKCfERr0/NAjILdYRLNd
         aLScKCqkXdnOgkmn4kpfOq/lrrAe/T0KR54G5hPUjAIqEDu6TFnqJgcu9AbSf+knvQad
         sOd0MRI4Y2nSZzNQ9HolKFvDA9yNJj2D/l3MKmeggAZ/EuWQ2R3VVEfA12bEeKR2SdjA
         ckULJwnHEz9HlZuKF/KyhdFrMmzNRcbLeteo5BwSyf62I/NuOE82MK3RKLwfTT5kVtbD
         Mm8Q==
X-Forwarded-Encrypted: i=1; AL+hErHoLdViZzooCYOKV7KuMTVFc8hz/4IubK0bL/Vec3nky6oQ/VSM0aP7M29E3LAPPFgBSlAseoqgSwjlF9uWR6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fo7AiX9G6/6Zqizd6nZCVpmSXyombTTIlGrC3wvVroo2fOoan
	RwQG2dYqZfA+EiQ5vdS/M1dpbre1tgiKRsM9NZuQB1H8JY1w6bZGuMFZwydeTFFU0/M=
X-Gm-Gg: AZFdTZfZl9ICqC02Bt0hJiaECcVEosUaPWJnwyuf/85m3nOPq/kIgdd0dVSUfJhlpE3
	RBVUF+2ypJTTT2bqUuPaPn2gn6MbXrHFhMjc0zsBSpG5K44zgyaXYFybrwuaBWUEqLVZyAfSjrI
	4ETpKMkoBJr4lh2lni106elpoLKtMF6l4do5SDrCfeCRymWq7zpHG28V1LvQ1hpR2ArVdU47BHm
	ffpZfTsBSLtJr+lOTOwkHYhoI7x5VbFGwGflX1o6ML6SWYJl24vrVvv6iGaTA9Ftm+ldvJP8JiO
	zE9oTpzjIjmmHzqkYddDhgOABlmqNCnxAS1WhNb4uuQH7RFeVdK5k3n/xU7fnUszPbqNN/Ypj6u
	2AaU8mXrVMgTvqIMrQ/QLOx7f6S/ybr6qgOddj8dDW86BxV2n2sbk/nLlyY+oPwXqIVZ7YWKL9a
	uPlYzjLwbwAj0vw6LAWruFsFkkMy+YnOTr6JNsoEtG1TbKXDEIS1YNzOqZvy1UWphah0kebCcqE
	vNeIKFyjaDbYvaToobDbMW4z1z+dblQq/bZD2+vvO/8KpZbL2Ap6QCQU4A8RyLXtDEdiSXP6/c/
	AYetazlJOJTJ86J6r+pCsYnS7fyvuOdR8aOnndOtRcaxz9eGFsVXTAuWvNckebEFH6rYEv2Zkzb
	9iPriKhs=
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr29001079eec.5.1796141959197;
        Tue, 01 Dec 2026 08:19:19 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:18 -0800 (PST)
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
Subject: [PATCH 06/17] rcutorture: Compare console version counters exactly
Date: Wed,  2 Dec 2026 00:18:04 +0800
Message-ID: <20261201161815.1637481-7-kunwu.chan@gmail.com>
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

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 11 ++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 21 ++++++++++++++++---
 2 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index bc51b598291c..b9603ce04fce 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -68,5 +68,16 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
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
index be1e943ca4d5..d63fa43864ad 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,39 @@ then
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
+			if (!badseq_invalid && countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0

