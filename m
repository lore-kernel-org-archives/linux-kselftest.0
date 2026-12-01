Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142017;
	b=3F7HeT5uAG4bU7Su5nSGEYsk3KXE48SuPSyeI5Otw6fS8V1ZK/ySQuqBdtQBjR+W6GgF
	 tIR+XUDn7yVQ7yAc1LIAPnZyT9LWzhHspf3Dnt9u7UYnkiHEeFeC4WLf0bC1tUGYcl24V
	 nzy5qr1WcVknrmq/KSHLCdynulb5Kv/GxOBhGgy8QWnQgan7vnIa3EnpJWby9wfRm+Q2F
	 7MBu7NzmVizGOCEnCEZSUDjs09hC/aD7cpYX6oIJM4f7WSCCGjJtt6npBY41ZX42inZTH
	 hkpiIUpWjiv3p/KZEfGa3Hi2lc8skTcC5ADRlq7wtqxzerOfYOsJ6zjj1iz0YghgDKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
	b=cKoof4yHjS0neDe7BkV/7kcrWg58VAqRmity7iYhVo74+oAFS9o+vJ2a+5zKZHsMge16
	 5KYh9kR/Pm3qfWWjWs6b/udHZcZFxuBWJGjqG6Mm5sJ75nDj/KvmBea0Ynuq73DvvDw5v
	 Z71VSz89O0MgqOY3WIaxOwlCuH3SWisObsCoDUYBF+zbm0zkcXJDagxGWwgvEEkDwAyBX
	 sJQGR4bX5DP9RzMvS15SVPcgfNcAtzrE4X/rgu7y3xH4tUkywIwQp85qrGzhhoGZmfT3m
	 PYHFnSyDBxAr5vnq3wBaUmR8G5JdHgRA+BCV0Gs69ubsGYhG2eRDKC4/2MemXccG4TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4dt2v+y;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB20A606A696
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB20A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4dt2v+y
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386cf1041cdso12062870eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142016; x=1796746816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
        b=F4dt2v+yvzMdd4DEX/1tGPGulsAmQC3t2jYKZT6mD5w6kRNZnaIVzOUT/WAjTncMvW
         u9eu7UYagFe/6XN9fzEef3o5a1H/0WiNgp1xCrVeSJrtSswuYQywCD/6dgcziSKepWpG
         yGim6L5U65jLgvUSp4TO904yEc1gF5CbCruPPGwRV7z9P+Crszo2UAF5TiFqB91Isfuy
         LOteT3VSmh7shdoc1n47Auw+g51Fef5TIle96/3VU0eCyu5xXRJXrlJmc3iRkLFiJrKz
         tzZ5cvUUszzMQsQXR4K0WCS4HLj2wzc6MfZcFhfaelV7evSNYGSt82WPXlJBjxF5rYkI
         3mGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142016; x=1796746816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
        b=tctoggZp0TaaDgmxRchcoU2A4Q9T6hr3IfGRi/bW/jjg1lBgE9ZR/CjK+l1FfKSr1H
         fNmciW+HfyhyIZ9GEUOfqYsEEkaMOZ8WgoCC97dlevNWQSbyHGVEEOQ2a4/+LYxuBcX9
         36xBEj4tbvtCkYn3r6mx/9a68mUyE5xmNiw5alTPfuSeRaQQ0nqCd8Bch22iRx8bCkuu
         HonOHkfQGeXC84H+cno/WcekcSe1kp2mRP3ivCng7cm1r1SDF7Ukx5K/KyOqBRA+9VJ3
         JlLp3eTAxH2HaxorzipEsNcs1UfJDCTztUmdhq1GCDea2vq+rZF39fvjltqK+OFkhB53
         +kvQ==
X-Forwarded-Encrypted: i=1; AL+hErEQQjBoRnaDgq/YBxcD5QWkl3Dz2i1PhhYVsNrZyIe98SpyIq0YVo72IrP0wRrNpqxxp/Qt1+mXN5vTsNPvhI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QVNW965c8kBSpvkbX6oRNNyfsJ2DEmMzKrzAn1ALbQOL8R7Yq
	j4cNp6gviqLYkTIWhUwg5eQYylttIG2DftJJYKjdyhs/FPzF4+NrqgGy
X-Gm-Gg: AZFdTZeyuPWCDedVuDPsLULxW+H+Q8yG79xT8RQZN+Ns5vpO42hVW6jWF3IRmXiyQNW
	XF1yrm/5PkOfdb40LusELoSFC04kJRobWpxmJaYyW+oGi4M95STUp5SPECeUi+Y56Y5kMxv8qTf
	46UAsuMPwpSeFyRii2NiVbz42dTIdathMb+JD1m5p7UrJypmBYBndW9O/Y0mP4h+f4HiUhGvJnY
	9G+691Tbp/Hf6iRtn3Df6UQQkMbeXi5v4QdrVW6zqEyuEZ4OG5MnCV4an2q9ZFYg/jCx4JU0GYS
	WtN578KoA7rk4hRqE3viAgTGQpsHOA0QxpR7Y8XzU2SAJZpc9hjgKQR2eVvnd4WKyZjDTW9lXX/
	d724S/98LjIGFtxvk1xFhlKBs/fH4meaBl7/CM4hFdY6ifwCf2sSxKcB123aiez0p6l3ZagoRam
	Fs4f3slNNbk84/TxHmL5uEf13i+PI5ew4i1cxVpGPApQv1DivGEBw8mXMMrcQkwiA5+WYqkkBrM
	GycICEcevI6IKV7P2vxbem70+W5cOhoxhquEWnbmtQkD5SVVfzlzfPDedd8Dd7ePizY/5xmMO4K
	aiuTmKJ5DbqKtVM6gRfMWErL9VJVa3oxRvgA9R6eWtuTvMtg7vCg0kF9TUwnJ8BI9YG9zlRkglT
	ho3jB7OE=
X-Received: by 2002:a05:693c:880e:20b0:386:b26b:d67a with SMTP id 5a478bee46e88-386b26be80fmr27040379eec.12.1796142015213;
        Tue, 01 Dec 2026 08:20:15 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:14 -0800 (PST)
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
Subject: [PATCH 14/17] rcutorture: Test NMI summary field validation
Date: Wed,  2 Dec 2026 00:18:12 +0800
Message-ID: <20261201161815.1637481-15-kunwu.chan@gmail.com>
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

Check summary field syntax, sample totals and callback counts,
including decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 5a3acea8c60b..2a37d9a25747 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -73,6 +73,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check missing-callback-count 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-field 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check malformed-counter 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check negative-counter 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=100 samples=-1 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check invalid-too-old-flag 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=2 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-object-samples 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=1 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+# Adjacent integers across awk's double-precision boundary.
+exact_count=9007199254740992
+next_count=9007199254740993
+check large-callback-count-match 0 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$next_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-callback-count-mismatch 1 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$exact_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-sample-count-exceeds-reads 1 readers <<EOF
+srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

