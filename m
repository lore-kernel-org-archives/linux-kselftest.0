Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118728;
	b=h/kqM+t83yQXhrPc5s+j5cvGXQQNATzAfx3fCmnj8CKkeK41R17sQ6arxgSUjI8RHcKc
	 kyBlF+CGAWqUo9aHdHCMG43nVyIaEgjp2xeNFUIaLD35UHhAamVIMvRSSrcleSXYYEhwb
	 n4lpMoTYtYSL8G33u12KM5xfJ36/h6++I5OpubNmZ6p/N6Zl9qDpIPkVA4x4Pd3tejCNM
	 Fo9LPA0C8RFyZRidfsNry1z3FtyX5cJxKeWgatWIlA3O8h10BkIA0cib+HhAbMlV/j85D
	 9OVjdKHc6mPYLEdZ3Xah3zM6m2/rh7job1zj3UmacbHHT4AI7Ra22uvi/HqckC+sfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uu/DkASTRMpcgSLeHawsAZGkWiOiWIuWy/UuhMbfDzk=;
	b=ZPKIvH+sEuhFoiPjMVeWZr5rWu2NzJ0D1Lszy+gHNWIws+aGQA8UF/Okj6r7FvjtynPo
	 kldIfRW4CCOPpcL0nM6EjFlyZ24WcPym2csJHOXp+7qmch8sDRSGa8GXaGSQMReCaNkjL
	 +pPn4xGB9O86S6x5X4SzWRF63ni+qGbRBs6hSLNZP9oM/oIrkTzaE20jsRs59Irj2Q7SW
	 K8MsIWKTb7Zz6Xm5AdkNpb9U5hC5m4WgbUk6GLX0MA92Lbug8SkTUB8UI+0jlQhWJHe69
	 YB2h9wgz34tJfLcgaUpIxQM8dSYR4cZVYAr+4KlOU9C5CQVI5w/3N1lF8FHe6xAVo9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ZudW5Q;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F1B606A33C
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 09:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F1B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ZudW5Q
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71bb0f27587so1468143eaf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 01:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118724; x=1796723524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uu/DkASTRMpcgSLeHawsAZGkWiOiWIuWy/UuhMbfDzk=;
        b=U5ZudW5QFbYpmNSEBZ1ceMj2KafJYmd2MFbT4dcTLywL7tESrn0e2LNMjN5PpCEHQs
         u6gMJtgbFLKRR0OUKf+pCRVp2xO+vKzrbKcEDF4yYusVDEKef4N3P9H8mPeK936CM9HR
         EQTBPiaYHA0wGNIgAI5X4cM+E0BZvRtDR+D7utvhDOF6x2zORvxQ2xHqwe8kMK9FGPlf
         HwBFlfrJhN+nL9hVEcunPafREuq3twsTVTeHDbUxdyLR18Ekzjwkv8LOmJ92eDAt0Edo
         zeIAIVRppBujlYuwGDL73X9ZBfm0XGSn1NI9NWCB6si0zvF7S5XeofLTjTegQ6lmGyXc
         TcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118724; x=1796723524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uu/DkASTRMpcgSLeHawsAZGkWiOiWIuWy/UuhMbfDzk=;
        b=fjT3yuO6O5I+IIe7JDfByk+umLjyTeFE2qhFvlsdMuxAXS+JQgpvtCpGwuIRXB1Ynz
         7yu3Glm1pvyGKoeMaFeM8Qs108fq7TSR+c7gJJ0P0MDqTPkNkDAweIZRSjUX8Z1ZfQES
         4reAmj7Wzn+faf0KByXJOdFrDED+Xvn00ri0sfFibRz/DT67SU3dHT7dqZO7s9Xw5LlT
         uFPtTB2kzxkq+QOi2JINATQIJ4RCbstGq+SFzw5pqwE39TnGr32XDfhWH3xvgno6WMiw
         KGeKKHTx1QtLR3lO8NmzRXjVc2hCqCNuXfRVAwwrwgmTnd5k8C9myJ6OxLGd3uKpo8sy
         KXPA==
X-Forwarded-Encrypted: i=1; AL+hErEn1HP1UTM5AzogD9OGjyaOix0B8mpkBOJ6hxSBL0o8Y3glbJ5H/lO83sw+Z+wghgSaEGklmktp+QNIm32LZPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jjqn0IGC7QAUHXSU0Ljel9myBr/gktdVRnlOmB3fgmMDCFaqA
	wL0nd1kk8tuNbXZzzg22yoRW7ZUPgsNxKT8DZY43zmsoiJdtEl/ZVBqw
X-Gm-Gg: AZFdTZePv3GlnI1EwnrmgiIuBQzaOhHcdasteKTCqwvz0M7ymu4wuHXlHCPurRrEFRR
	o0S8L6P54/ekZPcpa/0akIAnt/QxvMxdhm9gojpzRjCkxfHuRPdHRt8moqb+XvHhAiX+Hcod3dA
	zJ01kZdvK3KeQnLjb91zF1XRjUgiTkxCuszkP3M3KwwDuNoXDrmhzQu+SVVukayQQu0RDYY1/eP
	ONGFyzwVV94g5pVJ2jJeSJykvzaw+nQneYEZ6TkKhtgwIRcxwuqKojKU/sofwvJ3L49SdbZusgm
	GpQjlBpcoufNqY+0tsNnFxTZMZ1DH0L3c+CI5FiMYq1jFfr8MXpmTPRsUdZIPy3SApJFabObHNk
	EaK93tKMI6erbBMumTYRIEDivXhbAjb4mLUE9d++ld7rwbIheQwc/LUsAJfi0SIc7qKqJIFAEvo
	EbN3r8C5J8y8iOJmi4GGZJDwQszHnFb0mMlVtG45Wcnf08vXkayQRW3t/eVVWmo/+FpRUbsS2eH
	QfMgACfX+cMYnfddTJ6dZJJZpNrutaTibrFaIL2rK7235TmKAvcDTAYu0XK19BzRnShwmfqneTU
	D2tFxvvFbH+yceQWjhYhSz7/YXsiXcTnpni1cyY2nwQQ4cOfvdn+ek68Zzh9WJQ13BJUlEGb9/Q
	xtq9iAzWozSsvy8g8sOzxXBbo3MCsqxOXDH3UadSl8Ctrdun+71ZaS92dtWc=
X-Received: by 2002:a05:6820:7601:b0:6b7:8415:d780 with SMTP id 006d021491bc7-71b394b8053mr26209268eaf.43.1796118724497;
        Tue, 01 Dec 2026 01:52:04 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380b6f82sm22698287eaf.10.2026.12.01.01.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:52:04 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 1/5] selftests: ublk: complete a striped request with its full length
Date: Tue,  1 Dec 2026 03:51:47 -0600
Message-ID: <20261201095153.1012606-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201095153.1012606-1-tom.leiming@gmail.com>
References: <20261201095153.1012606-1-tom.leiming@gmail.com>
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

