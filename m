Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196437;
	b=NOcEQDc02oBjjPnKqDRV1I+sxsmLj4fOZyZyg/Zk44mvDSJHhjazEGjMW5itcCfy+tJx
	 SWArFfO0BkdqfZVIl/9E9F56RmI8m2Q+SZRpzkVqxqCxPg7qxQmiu0spLR9xlrw/zqeYK
	 RWMeOPUVFAMEfo0LnFtfiAE69EfbdEWFVSFWd7/vPQOoIia5bPy31KwqiEQ0kDLKYSMal
	 Fli2OscZFHmUywYlqwM7bde61mymfCJS/X97Ty05+Ro65l0P9eslhrL0nyklm7QjRHlQe
	 ac88tc/uxtVG1ACICdhzsDnE/NEljNpRv5hNoRgf3lQ//4eJe8zOBTNl3GJO77MF1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wN+AJTG2l4Lq0khaIrzsW+fGFGhOY/sfjz1E9BmrspM=;
	b=Jh2WgFb6EYZiX8RUEWxDY4/zu1uc7FXDlLjU3Iz+c77hfSH44I7OeReJKOHfhMNLOQuw
	 QHmfiq8vyyq8DsP0kjGKvYjG1t7EfnkC5f4W6m/NPHV6avIHWwCujj4jGXkKyYOAHez5b
	 MRulG6HXdk/WMWMIN61i315U3hPZxKViI8KwJ8KmVahwrOJVbN/+I8mkeWeFdM1I9AZfU
	 u079J3LyNR8BtfkQ2If+wK98z04CWoEXfcxRZwIn5rRurDYnbndIiTUvdltpwgSBt1oBc
	 XWAIkOMIV5rjume5iAVnfXB/eJofLY3gFS0lBm1NiHX0tZ8ytlvDo+lUAZfeTyws63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/RWm9gz";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5B7606A32A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5B7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/RWm9gz
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862a19300b7so4175691a34.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196436; x=1796801236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wN+AJTG2l4Lq0khaIrzsW+fGFGhOY/sfjz1E9BmrspM=;
        b=n/RWm9gz2xyu5kZKh4/fccx6bqHm+7VOBrILd/Jv/us3e4Cfv0tpLCJMBC6XzQ4Bo8
         4PWYHlelfVPWD6rwQ2wFCscov/6zWIHMUUilBx04d148jiXwnCKB6EyNA6wjCpB80BNG
         oLRBgNJtG5zAQjjdR9+AARot5Gq7dvutP2HfsMFD0r9EVQ9heJShlkE0+/iQE335/MTj
         XRDNmSWRdNkKJJhZ5TxFqh0dZO9DVPF5KKxVV7P83aih6EAHe4OVgZ81ieE0AJCF8pjy
         vsBgZJtNZ++uoEdodLr6k72Czn4PMJlGRC3ltFpxaD1SRU9Po/gcsUCOCiRoYRixZpcA
         iJiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196436; x=1796801236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wN+AJTG2l4Lq0khaIrzsW+fGFGhOY/sfjz1E9BmrspM=;
        b=1xPCAnxgrf7hneSEX3s1H/JQUMdIrEdSMKoTQC4YFvUN/MVYI6OD8gbZCiAK9dyFsh
         YVZdqxNzmpygtjwJzTeR9Q6U3JjybGD7pRIc5/WBZ2wK07sf2eXRJ68F45jWP+bpfSTB
         Xvoa+223C8ykrJ2tF8qH2y5xPlgorfq1LVFqdl2CNIX8T/WKrtuZFCIq1K+YeUxb9Ck1
         BCBsYeJh4v/fbPemE7Pp4YNCHRRymBm7IJUmXXnJo9ehHfZlgn8yW8U3uFrjZIVNaELN
         DN8TMg/bKdoGgNPcb1v3N53Xzk/xPag1tFcMMTAoSwWw47LqETriO/P8IxeTdqjhCTOS
         oQNg==
X-Forwarded-Encrypted: i=1; AL+hErGrcI/f+aEnp4z+0J8rDwQlrlGvuxeHQlECw4K1kIxe7bOIPNMb3SgDu9wbi1NHNj1ASoQAIFx/OO7jPW3qGsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KuXndGX0YOHbHw1qKzUD8we28gbgmaE6NS0hP3WZATY66eHHv
	i+CZyIVTiC9WkI/fhI/1xgd1bkaq0Kj81l2n3BuxL3vOa+lH7dliSEe2
X-Gm-Gg: AZFdTZcEGQPW+kKO1DDZZJyvGjD+e6XX4cBNIwhPwba29d1lUiu1V4MF6fh5s8MAb9R
	83sZBZEZ/lKLrsURKxzUKQknWfA1Mc1lpERmzD4cabad4KIHfKsY/BFsSmeAlqmPNTfk1r+4BHZ
	1GD14B0QGLbAsh1DDe04I+9pX9FW5XokIblaRcM6SahkCioqGn1EB229qaPqyH63zvvGxDXHaaW
	MQQ7qhbVXQLO69gmi21fsjqn+1DtweOG8VW3b0VgBskGzXH6JZPZkJdVRMn9yFBATE+8U7KDUuq
	PLflKFgWb/93w4fyhYfEq490A1+Rt9cEZ1x34lrarFu+HJS4aHZ5TVgvZTh+uPsRGliWEkaNw3x
	aqJbP8BRJOgtp+rwkIB69L992lcPCJOsMoTrxwPNtkT+DNmnSZdinvCqKxmlOBjQRV65mZxtfs+
	t3jSEO4oS86JGR2IXdEksp2ERj/sDwIW3HoS/rI9J/R7CY0zqRn5fbMOOFDAcA3UBxELnxRaKyx
	B4RkVEpiCW6rK9Qi5mggENUmL/xNTvjjHtPS2DU2sYJtOuxTnKJFgGp3Z3f6+0Ekwkz404l22yh
	BpyL9Thb5E4sifPdYfgD7EI48xCmU4Np/Q2pXKjrENLVx7vEH4ym22/5r/FHVk6LRcCiQFbH2gW
	2yC1/wseYekKvLA/02hCWZTf2+LBcuNy1TD0t/jbGGuL1vWRFw0JjexT+Tg==
X-Received: by 2002:a05:6830:82cb:b0:863:b020:b1c0 with SMTP id 46e09a7af769-863b020b786mr11888672a34.18.1796196435826;
        Tue, 01 Dec 2026 23:27:15 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:15 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Utkarsh Singh <utsingh@redhat.com>
Subject: [PATCH v3 1/5] selftests: ublk: complete a striped request with its full length
Date: Wed,  2 Dec 2026 01:26:59 -0600
Message-ID: <20261202072705.1288588-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202072705.1288588-1-tom.leiming@gmail.com>
References: <20261202072705.1288588-1-tom.leiming@gmail.com>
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

