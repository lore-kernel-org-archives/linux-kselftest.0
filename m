Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360927;
	b=MxR/4soBKlqcg9B6M14J1AY1ODeAEbiJ5q6kQJUhreluf7TW8zte52YYveNh39Wo12ea
	 Y4o8Zntzy2rhDQupqJ/KoaWOI8Dk60saPmW3dGkECTjKyawRdQr+Y0pMYF7IDilq72+yp
	 kfGpJy3IUy6qQhs84kreyY7bjn5m8b7ybJT0d8SDsZMcgoz/ArlhVeSa+U2ZjHYmRk8y1
	 xEyIRzQebgHmEvo7QM/u9DfGCO/enenvPGL3KhykAV77giiIVE1K4ALiv9pc+png0Yth3
	 UiTYiH+jZmMzuDa5DNaadT5GWn856N5d2518Vy+RRJJc3J4lDGlyn6xRY6/m6OODrcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
	b=Dp65Za9rjpVxuZZBuxd2rqL314y9Ar9yyQ1ANudcWMrpfpvG/tTy2gSiqgyFIRRcW0lx
	 RVj98mXm3zG9iEbyDN+5NSZB8UW75kjz2bgs34VsZ9iwuTaXNd/fHcm6B9dJP+DPtW3K4
	 Bk5rGOLYKymKQyM3f5t3UHfGGjvHJYJFoekAsTKS3AJ8Z7eeEnIL4CAqaZW9qYrXgPACP
	 NhEpDAul+bITDjHRFoLLo8290JbFgfP5hgSrEA2ckt+3XOhmmCms/+F8bficj1gigcMIp
	 ioH285we6RP4k1dBPynLcLm6fHFNVNGS9sGIU+NyDMiL+oP0+8lXIeI4yCLlcQfp8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NQqnbt;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075BF606A329
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075BF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NQqnbt
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso601513a91.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360926; x=1797965726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
        b=g7NQqnbtADvQ8Bn4eSmq1roaPp66A4v4mdEzd64O+Gm7e52ApuHlPLh8u6N5NFKx2p
         qyQ5bdxVBOGtsc0JFzTgwGxEkknmXMljihbY8Xs1mry4pGHTB8+o0sqom3hvs7pAGY4q
         7K4lWMcwMz+/kvH63+btf0cJ21fURfFBTp1N6nKifYJxq2Pq2Fv9nYAWXepSYX/smO6k
         BawC+IVVk17jT/jUd6X2M7fPG5c3ZB/rg3+nmh5bm+9xU643fjrSF00Ij5kgYdzNSlC6
         zpMtUC2/REPxM5lWpVR7jifs+SylG7ZOacQRH4Mn18lDbfJfP/guAX+bpUlmgC7uQLZf
         SCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360926; x=1797965726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
        b=qU2vrzSWujpUATxwujoj9xmIRb1KQ20u9KwER1LbM9912771iMtb3y9uJ50xOrzjiW
         v72NkXZNU0/lFAxKKh1rdrCQ/tXjenLAA8MjFoipHbFQHFS1BXu2Zidr3JO83206ZZXj
         EYOerLfaeFSq3lGmxx1fDnVZ2YCgC4OnEYNmS5QHH3h9rBkUlzTDsSJ7aV6LzAdp3G6q
         8QJUsEmY21BQiTZzxKu+JWQwe+x34WFyLEZgaZCkf+m40LorUfbFRwloZyYP6mbKJ9BT
         oRntnPsZ1HxaE8hqcp+jD5HZCLEvgDQugM7HrvwEaGERh5iIRzjoJyF8BsNJzx2hxb4j
         OrNA==
X-Forwarded-Encrypted: i=1; AL+hErHzsGhnKB+QLN0YyBFu0FUzIZhnhr4lBkjb1+kw96Hq532+3Bz0TQkubQjJhVHwTEsPrgg1WskH5p/MQkmbC8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+3cPDV5YDTCNU8Ljsf/k4iG57S5zGGnXwe2drM+IC1o95iDNh
	dCalgJaMLH30b3kfH3ZKdnLRNYPbIC7D14uwi68pGmH0orcEJ5ehRGLu
X-Gm-Gg: AZFdTZfxPYJZknlKcolnxTnSa4dw1MLsS88zF5TGnikHd/9/20TAbAJXfh1gka3mAyk
	q+hHm878q/gGvFvpYejHyRbXx8x7PlDyrzdodqqxigvq13a71zwgHFSzdAsAoYZ79fip9JVDp8k
	yKUD54b14error2TAUS6EaM5q5V906+LqlnQ2MdFTk2ck5scP68+25jlT83ddbtcyjimuag23+W
	QaWe3fkpX8laSqTkWfmbSJhWMfX1ecFAy0Obmdh1IOJmOoY+UUt/mEreEvdKGmRfSWPkq0ZU5Ic
	JpJUeDu7v2JhRNYOORqRsbUGIrxSqKCgSX03pFqh9FT1IMdDQVmT7winwxC6C/q/KHVD8KU/vWs
	nJ7xiPG3noS88qgcF39FEcukWg2+iZjx2yXNH/mt9c/sakq24dGQsIVcv9pwwxtLthXetDw8hoJ
	nJ8ssy06/IDoWB0IbDKuquwF81iscsL0Bxn6+rwQZ4QpNfEX04dqfDxZU8j2f9sdsFlwQ/P+xFw
	ulOAFF1HkaN0ZJpuN89tFHa/XzFN9DU91ugjwb2fZg99qcMg2jgfkRFU3X1pc0ZKTlIQSjQ5mHE
	KLRlIanp12VYcL7aAVoVaRQ4EAW8Wqs8M8h4O60J13jYNs1d9tHC3ZRGzbpAuyW3puHHcSBBmiA
	Biok5X1UyKKAqrmW/yZsilTT5QVk=
X-Received: by 2002:a17:90b:3948:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b94607e48cmr339015a91.38.1797360926338;
        Tue, 15 Dec 2026 10:55:26 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:26 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 3/4] net/sched: pie: correct tc_pie_xstats field documentation
Date: Wed, 16 Dec 2026 00:24:33 +0530
Message-Id: <20261215185434.389210-4-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

The comments describing struct tc_pie_xstats do not match the values
exported by the kernel.

Update the delay field comment to microseconds (PSCHED_TICKS2NS() /
NSEC_PER_USEC). Update avg_dq_rate to bytes/second (avg_dq_rate *
PSCHED_TICKS_PER_SEC >> PIE_SCALE).

Documentation-only; no UAPI layout or runtime change. Touch
include/uapi/linux/pkt_sched.h only

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index 257c78013e12..1705f8ed7eb2 100644
--- a/include/uapi/linux/pkt_sched.h
+++ b/include/uapi/linux/pkt_sched.h
@@ -920,9 +920,9 @@ enum {
 
 struct tc_pie_xstats {
 	__u64 prob;			/* current probability */
-	__u32 delay;			/* current delay in ms */
+	__u32 delay;			/* current delay in microseconds */
 	__u32 avg_dq_rate;		/* current average dq_rate in
-					 * bits/pie_time
+					 * bytes/second
 					 */
 	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
 	__u32 packets_in;		/* total number of packets enqueued */
-- 
2.34.1

