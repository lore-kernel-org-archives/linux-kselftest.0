Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257969;
	b=1l/BdDYvtshXCAKDUBqycxV+Z0b26Bu1dOnoKwk8UGHNMutc7l9yHFXQgAj0QZ8P+H1x
	 qauzEbzFclesFCS88V1h5LRpWRF0PvtoacTR9h0AnIMxjfYkw/Y4fmT15rBiLRFSDu4f0
	 RfkePgpWrhRf7VWwAJf4q+i1fUIFdoHnerTHVbgw0/+UBpe7PaDzi1CNzTtTKwxilE/ei
	 mD0unobuislMqsJ6jv5SO8TzWPupHHEMMbuh+Aqy2p/c3p5hic8emQTdbwpz6Ql+vvMBV
	 XIL1XaJ1yyuJuuBs2RfLMCXzHfAu9Voor6UNfJpFA6IP4BvsoZRXNQXnPgbczhIC4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wN+AJTG2l4Lq0khaIrzsW+fGFGhOY/sfjz1E9BmrspM=;
	b=KNrequmFsfrQn1aQA5K1MbfSs9BAZHICp8ir+J55lfD/w14VIY6hJUQKZXDMtzsDf+gM
	 MLKMq6N1v6QltQzM4YrMJJC/1ozgQ5jSraL98PEV4E5vjp1k1awIBRamqNe7SjpVzLB7m
	 bvh2cNtwlEnrLL58abS5zFfrpc2qhskDxI6WkfpwAsSfwSOUYV0A5Vwx7TGVwSO26dDxn
	 b9JCR9y13bHMmkWQCJEceKqyLTXk+emWJ2swdiaX3Rog4+y+l3bMpxcBTGwqxU4jJFTks
	 b+YTsYqIX9wdjC+wPjb4nDl2U0dup7dylyBrTjRurnKrX+d1WD5TF41hd40s6E8chYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY0L8sjp;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A44606A32D
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 00:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY0L8sjp
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8633b750a12so6345983a34.2
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 16:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257967; x=1796862767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wN+AJTG2l4Lq0khaIrzsW+fGFGhOY/sfjz1E9BmrspM=;
        b=iY0L8sjpeb7qpgmZsI+HyOTJdm3cnqWWuzigUTCqgqotKZIhRRnVUqOnaMRNt+fYom
         CvpqZPv9bqKG2sIlzzIIyHOPvXFfQ3kWgV9UOBZzU36TgQ9jEgMbhlfCQuOWZg9OEYNL
         YWIvQV1BVMWX+68sKSrSEYcpTA/5aE8hQDqva9GKlPkn00tpoxNjCdYpnvSvnakH9/6g
         Qrg/S+oVCddZxAp+Suo0rvSGfQvtOZUIpmjqw/Schddq8r+yZ3zvEqZp+lVzuODJqWXF
         vNnYLp+wBImygRY7TvxvACh3Car2dp7B2/Pyz9PDWJcj88y3+lpqPpDWqejiPlvZpNQC
         7ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257967; x=1796862767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wN+AJTG2l4Lq0khaIrzsW+fGFGhOY/sfjz1E9BmrspM=;
        b=yG0BA/S53LWG1IymFnR0cK0E9uHhM7fs20VfJNwYiRCM6lQHCgX8C8UWSApsiVZhwx
         MXkSjOlbUmMaVdJWTYIQGOhnCtOdNpfYQY8CwM2V6JsQdA28Fm0IfjPtymiAGGUZgff+
         LDpNYE7/TXqJIJnPPRULtriiz0liOU7mX6QKph922Kw0CZUVuMqCP9XsvTGnU01zTFDi
         qfniBrKD4633Ed7Hb0M9W4MxKrYtftJvm1QJ2s18kCrHyAGgIctCiOP4qhdLcfGGmMW3
         dydTyH8kl99+tJiP3xlD9nKV24UnVk+TgJ+wy8vQ+EfkkeEEhjZGXJt2D5+ph1cC3ili
         4mGQ==
X-Forwarded-Encrypted: i=1; AL+hErH3tGedlzZqZ7ehwRkHRafAp5V3Xw+YfPzlMZCBHhxAf4PPNNWRGlJMAXUhb1CskPR8gjkiBVoE9WSXcmKMieg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mcJK+8gm/A/g1dix0YqwO9Xo8tRr7ZbYbfYndaJOIcnLmIVG8
	pK0/YOtNn/hi8e5VjOXMimTVYKt90SAInrMIEnusnph3V69n4WxE+1ou
X-Gm-Gg: AZFdTZelWPtE6mhJmV6PwrxlJS4fca2Kl9FYsCvKg82yctkcvZzW6sSbXIeJQJR0XE/
	Nuasp4eJSbXZ3GEPYGP07NjrJRij7HDLLCaScET09kphNymGM225cgTr6a8WP7rF0kiRjudtQ6h
	LJCiczk7/o9vCnsMAJQV7zxJ4oZMvfjvf8o/RtLibuOa1psachpchcIHOsNzAcMuO/ViOD10ZzC
	I3YPvp5tetO9v0skAVyGOnxYgcYdWbdQ4x5ZkofWKd07AexBo1CaLbr5GK7W6xSBZ7Mpr3Gu41g
	BIr6cta78UozKkSuLLemRdBVY1umWt1B45U6uoLGcHqfZd17sVZafmW99jQOyNVgIP2KKpFY3vA
	HLsic34yK2JnqKMXNEgz8we0QfzqYuk4kwTnw4SaWsw6S/ynJjdMl1pWYX1XQNIQA4RwsU03MBO
	CihOj0gdM+7q/gA6QUZUakMSFWVJZVCCUDITGYc7V6RfU9RJCa8/q0MSFsd7IUgtPWNTJKVVfYy
	wTE9U8OlN6rSXjzgYKYp1Y5nIcCpgU4PM5A05ZCFm6yEsMpPAYRR5dckC7dPNideO4lQqvzT2+l
	ensQon6ULyRQRIHBRgK2ePN0CtnmU44uHV5pvwCLeken1dHD0vgoGQ9rawByQHuhRPk4GhItwQ9
	Jghqtquw7/qAdHy/odYsoqUiwlcJPQKtsIx3oq3wsq6BAKUhoC75mYaTYdSAg3ZXN4R6zi0r5G3
	C3J48=
X-Received: by 2002:a05:6830:6f8f:b0:863:959c:7994 with SMTP id 46e09a7af769-863959c7bcbmr18855641a34.1.1796257967521;
        Wed, 02 Dec 2026 16:32:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm32213309a34.22.2026.12.02.16.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:32:47 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Utkarsh Singh <utsingh@redhat.com>
Subject: [PATCH v4 1/5] selftests: ublk: complete a striped request with its full length
Date: Wed,  2 Dec 2026 18:32:30 -0600
Message-ID: <20261203003236.1514775-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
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

ublk_stripe_io_done() commits the result of the first CQE for the whole
request, though the request may span several stripes. The driver is
about to act on a short result for WRITE and zero copy again, so each
such request would be requeued and its rest redone.

Keep only errors in io->result, and commit the request length if all
stripes succeed.

The removed check of UBLK_U_IO_UNREGISTER_IO_BUF only let the byte count
of a READ/WRITE CQE into io->result. It did nothing for the unregister
itself: its success is zero, which never changes io->result, and its
failure is still recorded.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Tested-by: Utkarsh Singh <utsingh@redhat.com>
---
 tools/testing/selftests/ublk/stripe.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ublk/stripe.c b/tools/testing/selftests/ublk/stripe.c
index dca819f5366e..63e3e9ba3608 100644
--- a/tools/testing/selftests/ublk/stripe.c
+++ b/tools/testing/selftests/ublk/stripe.c
@@ -240,11 +240,10 @@ static void ublk_stripe_io_done(struct ublk_thread *t, struct ublk_queue *q,
 	struct ublk_io *io = ublk_get_io(q, tag);
 	int res = cqe->res;
 
-	if (res < 0 || op != ublk_cmd_op_nr(UBLK_U_IO_UNREGISTER_IO_BUF)) {
+	if (res < 0) {
 		if (!io->result)
 			io->result = res;
-		if (res < 0)
-			ublk_err("%s: io failure %d tag %u\n", __func__, res, tag);
+		ublk_err("%s: io failure %d tag %u\n", __func__, res, tag);
 	}
 
 	/* buffer register op is IOSQE_CQE_SKIP_SUCCESS */
-- 
2.56.1

