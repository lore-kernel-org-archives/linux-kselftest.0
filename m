Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390896;
	b=l3oEr/RC5UjQsGiaj21XEPdgVfBnPDif9c9O39kO/7T0MFN9FT2ba6ZEZHf3epIMZAvC
	 xhbdWsFCoOBx7SVUEhduUl9tuQOmP+CvQiJE4hJKyloLCtDHrR00d5QpNhpVnjepojlgr
	 ddtKuMi/yxai3UXQVJTLWDiC/8IZSYYkvpHs/jkbhGNvlT15YPSgkiqxR2tZJqknrB8O2
	 AZ4s0ZbfFb6lz6nLJ6zwkhV+Mpc4K8si7AV6bqxCBmriryA7NQZsQ+Gdg6c2jsj50pQW/
	 lieXMZYhLeSMZ3RtCI+/utrcd/t6qGlaEa7zc2Fn2G3UBHyfDSjj6a5ze1Xh5Z6Jt+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
	b=nTwxSOJ9J2No1EOQHuP9AtYnQM6leaeWeL92XwwygNPRcIm3A4E+xnAXxzyiqatQuzm5
	 yQMZbruC0BfoeH+vrm9/CqTE+09XYKVjhB6uuz15evibfTgiBtoq7qTQhlbtBeZkzvlUC
	 UC5mSXyPa+qNWbWEobHig7YFZ1F/6Uj0W7XGnKXMa5RpeQ8Mb7Cb4j8hJWdTKCJ38QXUD
	 gqwW6sZ9a6RLuC9KBnupksh5fXIpOr/mSQwz7W4cv3KwoYQ2zfRCsk9dIaaLU1E+TP3P3
	 tjgHy+z/uU2K4q7U89CTX7r8dqdyXETxB10BSpNu+sYuUv5E7EUKU0c7eG2HXsJYE+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftrlkrdp;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4321606A322
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4321606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftrlkrdp
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2101065b3a.2
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390895; x=1798995695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
        b=ftrlkrdp0wSqNDBnuGaOoUh0Mvv+pzqZ9FD+qo4PsSBTTm4ABgQi04mvCx+B9ZV8NU
         oCN3ck5ArBCBcZsAleT0I9YSe9L3VApOMo1i5MQ/IJOCe3iM/x2j341SI8wcjFuC9n3D
         E6T5N244t2hmaPvNvpPDcIj0yiwtCYuzazZ8BpRcFYTDHQKqevD/h3HSTY+bPw1FIGN1
         l3fmXcBqQmLmLnRaoLjSLi4YGd19D9QrUvZueUFZVy1rywLJPI40fyr6NW6ZX/a4I6Ph
         fhzk2rMiL8LkWGX9HA+LCSTC/esr5IWtJKYsMOEKUSmkqm6s5wEkGDgoT//zJZsY8ykS
         /Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390895; x=1798995695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3fSbiOu7gl8ZZ+OLiM7WAs4VBph5e7zpi/89qK2Oc0=;
        b=yiGWChimCJILhcqDPtoAdnDCNaDewxnoXzW+ah2qEyUPvzX69c6VufuHYKXFDupoUX
         /Xc4d5JvevSM/gJ4ffPPJxzlp0zC+UjdR9tnGeay2STH4zLT1DDko3eV2J+c8CW8asTD
         jXXulvqFKwTN/rTl0D3skD7JR5nSFYdBCfTagsDmNMqRTW7gXL2ProhODQy+pANyJh0k
         Kn5Myft0BTlXKU/qohH2A3Y34UBO4DgvmshzQpJS5tjjCvD3CwNxG1MRN8Wug/29yXvW
         QcV1R1CUqHTgI0zgcJrxlzJ01at1TFm1N9mgz6om1pTJHtQsyfftud4CJv3sYiu3FEmu
         IJGQ==
X-Forwarded-Encrypted: i=1; AL+hErEJnsGuv7ReD4WK+1c38t7M1x76mUH/AXU87BSkLPLGt2PG4nzA5w0yuRVMID11VHMfy4iZI/FR9aQmskMSFLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfrs6SJ3ogDlPWJEq2skQr9v2BcZqGM8mDQa5sWMqIolslOH64
	rKN3XSJm/aYT8EZbJ7V38KZBt+c12XrSJN22yL6k7vt+yvIMZMij2wEi
X-Gm-Gg: AZFdTZclNORCQV/LTzoWu2SGjnj4SIDDWaA2yxlPm7VToXnnhizq9ARacCuRvdi9FJP
	Dt54Xvmd5VcjKEujMCjXIMAGTyK51qa7eseDZrTa+zHhv0/60bJ7f8vWMPyBOFvkGFq8OztVyWh
	SZUTimzyEvbwkuQ0eyV4EfgXsUYSx9Wm2EK9/h6f9Qdd0LCLjRJh+Q5BMpWlq7hSdPjcUBBstuO
	bqJucjUi5MKMSg6qIXtVSH6azDja8WXgjPnxmzNrk4zSoInladcsRFz6LHj0OBIbEk7Uve0QtLN
	ay5NsK2smF3znhl7kda8+VJGCOyRF9G1leUFXKxW17DNoKghU17NnrMcPk7G6JSVSAAC10lMfEX
	xS4SSFulCraXUu4KiTmo8dM7YLHI2gxv0CsjTtjoyOk6Ze5h1vKfcjcp1zNtYRxgCgHbFWdhiPx
	3dQXu1Wti82RgnGiwKvGzCo3vFEy0wUGDVimXjDR2jQUZFknZfdyGi/FWlp8+k7iJvkerb4lIEZ
	Kt6chRJn0YN+crtI2/lZAVjscTbLwtmVpokxrvTiUriciY1nFh6S3NN/Qz+Y4F3ql1DDnOyOS8L
	fSNRlsDZCiXw6+/7A9eZeX2/TrcS8G+iFd6o98P8nodSQy+EfZrhF1pp5xu9RXBeaAIl7tKCgYA
	6qPy5U+hIQn6Kr0tRPIwp9tTgcSB3GmPF+DtAzaP5auS9g396nUGkRwLzJlvWy8F4vhGJAhdpCw
	BUbV+cG32isvE=
X-Received: by 2002:a17:90b:4c4d:b0:3b9:c3a9:6d6 with SMTP id 98e67ed59e1d1-3bbbb7e0186mr13907157a91.65.1798390895107;
        Sun, 27 Dec 2026 09:01:35 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:34 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/14] rcutorture: Propagate kvm-again batch failures
Date: Mon, 28 Dec 2026 01:00:56 +0800
Message-ID: <c554077e9345cbdc42e44c0f8f1e3133e7cb0d84.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

If a batch fails before starting a guest, kvm-again.sh can recheck
the old build-only results and return success.

Stop at the first failed batch and pass its status through tee.
Only run recheck once all batches have finished successfully.

Fixes: 7cf86c0b6279 ("torture: Add kvm-again.sh to rerun a previous torture-test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 tools/testing/selftests/rcutorture/bin/kvm-again.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 9060b3dc8926..5ee19e98bff9 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -247,6 +247,8 @@ if test -n "$dryrun"
 then
 	echo ---- Dryrun complete, directory: $rundir | tee -a "$rundir/log"
 else
-	( cd "$rundir"; sh $T/runbatches.sh ) | tee -a "$rundir/log"
+	# Preserve a failed batch's status across later batches and tee.
+	set -o pipefail
+	( cd "$rundir" && sh -e "$T/runbatches.sh" ) | tee -a "$rundir/log" || exit $?
 	kvm-end-run-stats.sh "$rundir" "$starttime"
 fi
-- 
2.43.0

