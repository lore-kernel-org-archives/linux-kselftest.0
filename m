Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006395;
	b=zrz7yvlTr+HUOs8cHGLlzzVlv8W5M7Do2tXGln0eJRhF0MLghr67Hct+HjHS/fhcBXDk
	 nWE7afVKZqQsz8NGiE8sP3e09PgXBQwEUzcZvqe7anM48pcGkao7UZeE7rj8tKHw36Sfk
	 GIUFsREtjRPOQgv8MNuPoiekXFwg+cZUiK6bpYgF7ZrFYMj5i97r/mPtctXovro3lSIwq
	 KQrvk0ltxl8dC1z5lI4aC+gZaaoGtxnDRNp+QMbkBUQwsL0s87OtKBKgIFZmg/kmMjhdY
	 jj0SNx8OpkjhCcXz93jaqiNtOthdPCpnLXavxkiXh52eLkHM7qWbHEuv4VFF6W5tSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EVoh+fzxPfGHkUnIUEnZvjZdidSNGe0kGH20IA7nImg=;
	b=GmbleU5CbUPsJCksltKWt7F6iSJ0XcwnL5fAq791xj2O8ujuksMW1sxG0tygb8gjbHgZ
	 BvQM5Z7sv73W+CCYPmptkJxXSoRW7KHTdzFkiHK+jh9zhufVIX2YK8ScTKrWz8LGBkqDL
	 zSYSUVzu+EZ1NU+OdmBzSJ1BbbRUxTP0Fp8L9WTjDXJEOOmTvPOgnGIkTsP/V+CyrS23e
	 tgZg6SFtcr1+Qbd2BLFbJGlCBN4SbrVBtfsFLXECgdo7vWmotb7j66tMSxqBE9HegyxOX
	 6TGJmvCpy3PbGqJz+XpG0Hl3Q7gDH1oXQNy/lK+lhi9SQWjU8GYHcw68xODpmc621aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXXqGQWk;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548F4606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548F4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXXqGQWk
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8633b750a12so4354368a34.2
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006394; x=1796611194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EVoh+fzxPfGHkUnIUEnZvjZdidSNGe0kGH20IA7nImg=;
        b=kXXqGQWk332TE4HH+/a39lisXoTjp17kT2DiZOieDIaZALojcp4/Jr7onF6sAIiGt3
         fXuvcSllgE4NCsWLILEWfNJSOoz9Mbqb6LyjH0IwRfTMaTJBtK2nXIZzyjR562P2Gd/V
         v3s84Jd0MZsZU7VfUBxm4zLcEVJlJcAnQGGKCMS34w/kirkQwPvu/0xel9qd1MtWvI9A
         YhOAJhYx5/m0nHXzTxYomu/W8bI0SKmb83F+kC69ySo53usacbrxsP4uzVFxY7SsuJb9
         GtfHH1OabOrnVIJOxVu7YStF1ABkKR+o5uFJCmJTBvf844fSOpJrHlKReMc0BKNWvJsR
         L94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006394; x=1796611194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EVoh+fzxPfGHkUnIUEnZvjZdidSNGe0kGH20IA7nImg=;
        b=VC9nnL17VFTFMA1uBnohMAYE8/Br2RuuGWNPh2lZrDrjClhkl0NTUxum289OApNp19
         SKH19mC0UlBwXsgNs07EcMMwHQeJhyKo7K4JgvyLEgDSSlQIBljqyqZs6/NLHtO7TZNn
         jcEMPuFFuUrAKXSA8pvAf7VFnKb17bRiceDOl+aPOFTHNw7v9K4cM0ViZ83moI2oHuCL
         PvyW1CWu2Zbn/k8GfqM8JPc7eTNpIgPsVS1mpZmDWv6xPEyn+qFaFd3anOptiQDCI6bD
         A1Mx377gnpIS6eF8Js8B1SK+rAgchq1UbRbe30DP5NrfABKFSfgICacN+CNTABYCKeui
         GIyg==
X-Forwarded-Encrypted: i=1; AL+hErFiZ5afCsuAMe0SJyoLdzNSskUgFqKSn6uXSYvssZ/Fc+FrwOZQ5G5wo4iSWtODF+EcvxAmD4/jd1ZOJCOjqCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wCcAFKAFFVNa7qtL4H0NqgiGV+nqC/LlM4LQIKm2hRNeaHjcP
	tUHcHc+C9cL1WcyD4LExMnDThTbdTia/qBYlFahESVYsCM+Fr2hcP5sH
X-Gm-Gg: AZFdTZftdb6pPGX16LhH8HteeF9nh3wzXs7I3hU1jjdQ+IfGZl8ePwe0ifW0Yq8V16U
	vPUYCuW9ZGve+mXfDiU8QIj+yfqZiuEBbvg6tP4qEsMAB8v7YgC6yWvRxv6qfZLsdyM26hsbYrX
	bTpKempx6VfH1weloCietwb3ug5xdGyOQhkSYEtVFsD7Fux3AnXO9JSbYFb5azCQ+htPycDz2sg
	JrO1Dm5idpio0y3O7Wq7A+mv1aqYIVlUmWdRryZ+BS8uRijCbg1efXABs1eFVre69/o0Zlddl6o
	GrVD3QmfNYyfR4lOS6n5UlMTo/zNjkMOGtF5g5WDIFVhJGFEcXwXIyQ6NoVPKGzdcjfcEgAsAGH
	EvC22c/sIJqt/dAx7Bmn1OAMm8bBrtOl82EThNx2lDwdo5T+zvtFpl/1yXNrHgK7Hv5b9k9Ju+M
	Bi5SM3OLjdxjXAfjgguxe4AdKaer4vog+rED7apcV175cvNCm8lDHFEL9MvWvyzZpavy3Q1pIXU
	wpEajeNAq57SpV1kunUGYI/0ZRBqkJEd4cjgun1E6YFN7N4XzLYrXrDgixNBBwGdyhX2HKkKcw3
	08GtWGFzgUjcPdbof+SK6s2i6/NN5lYMJNBZegRHn+1vHkBsWro8C98zfS2g+KunRMjKKp8ENk5
	L4nql7pZCCVHG/tEu9fZB7ezgirQwGf6ghp4easB3pE37NsnC2WCF09uP/Q==
X-Received: by 2002:a05:6830:6512:b0:862:acfe:9281 with SMTP id 46e09a7af769-86315979898mr34606714a34.15.1796006394233;
        Sun, 29 Nov 2026 18:39:54 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86322db2d1asm21254554a34.4.2026.11.29.18.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:39:53 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/5] selftests: ublk: complete a striped request with its full length
Date: Sun, 29 Nov 2026 20:39:27 -0600
Message-ID: <20261130023937.606428-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130023937.606428-1-tom.leiming@gmail.com>
References: <20261130023937.606428-1-tom.leiming@gmail.com>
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

