Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118723;
	b=BHbruWd93IYcgoJferhizi0vgT8Yw+89lrvp2jrOcaJyiKAgkUCtG448v7gs8FUDmLeB
	 9BXNj4Rl0LPCpLfPNEbs9Ux7Sg2NM5CY+4PEoAOh5PfBBUCrsSZxTWLPTBPAjyEW6ghlW
	 7UKkxcDTxxRyz3gUQk+K/CZNX1IBrOY4OTiWHW5t4vMlou7v86dIIqnMuxd56MKultdra
	 nFpOpxNliAJrcKvfdsJ8zdxvrXeItojQ//FpIz7J6cr3tkDbVylkyNQkajCo0blaqK2O5
	 keHq7cwaj5juxXfcuE9FAdDcF7PrY1xJWz39qSZJDjSkMNpvp8lWuR8Oha4EGD4Gzrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MBXhEukZyGRd+tLkkXS5U9jSAcd/AoP5cm2Rsmmvzrg=;
	b=SM/gcRSuiIuxjwWMTJVyAmOsmClcRKE6rA2FbWlbzclqXsUkH7MaHE/iTUN2+sOupg8a
	 4LpDfEo55vyYqLiLSy7xjI35csXPDHfW25LDQwni4vgd1mW1rSTIksA8RlSPZh9TxXQLw
	 5N+QqECjsZWLGzAypqQUcbGmfVb4SbbBAeXFhJVEZa2RYxRDXnOlSxIMTPgRbxK9QNuM6
	 pJ/VwUNTmCaB33mo6upaIiFyFSTUa3Qut7s3E9pNcLGsoVNTFRPpe5E5d4NGsxSXi1Urq
	 Oqz48yAkISOwXaG0CntL9Rr8G6A6DarHtWi0m5TCa/4L8JbF/DstdrIwbut3ysTAF/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZBFQD4I;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE84606A339
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 09:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE84606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZBFQD4I
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso6621875eaf.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 01:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118721; x=1796723521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MBXhEukZyGRd+tLkkXS5U9jSAcd/AoP5cm2Rsmmvzrg=;
        b=dZBFQD4IRA9ueY8wPluoRGEsCUZsIdUSoi9A46f9KzjFdOWs3fNN8oYsLesB3fNjvv
         08A6NZmY8cn7ljwn8G2buoXnTMlNLDY/XDw/UiNAMTNPegzmCAezj/ptQbPDNO0buTi6
         wIv2IXaeUfP0BmiplF02admlnLKzatbrvZN0gP2jh/PGs9pa5X+nGm0TnZVvwmlMm5z+
         3mio0RcasDwCFwuJ3+KAft9WsnYrMaUMnbSl9UcVl8RcQNheLaUuAi7C1O6n9AVDIUqY
         HEV2QchBHFpvWFx8I4vfoNj7qj4JiyP4Ey/Fx19Olur9ID8PXHQkF04cl+E1qeTnkabo
         NdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118721; x=1796723521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MBXhEukZyGRd+tLkkXS5U9jSAcd/AoP5cm2Rsmmvzrg=;
        b=h3MUR7d0pWmc9M93t+wJ7KUjyYWp+uhHGOfYhf0F7o/tHquCirapQfyJwVR+tVSuU1
         lUnZkfsHKBqreJYCb4JKp77vxhFZJFiOAdOrMJVNVgqF67rzTNS8kSpoU10te+rU4QHd
         JmFybzSkCwuBmEzXeHXAH5MOFeNqAVdYuLbtasF6Or2s7aKocHFJsKtxj1cUmp2aho0G
         ua14/bjO6/me6/QrfSCmJ8Bo9JPmh167OwFpM5Y7+tq/nOTMCGJtPtJxnppvFxn2isqh
         HuiazmrmyKdubVcSp8/VwsGCUFwVEOojRxJUkW3TnQk1G5KfSfX/m9wQN7LlFuytvLJM
         JWaw==
X-Forwarded-Encrypted: i=1; AL+hErHoTP7TOeyR32RmY5e46TPdYGYVRzrOdRU2r7MPn9KJAX3hqTKmCMx3Rz1Q8ZmrIqPZpbljouljwI+4ZGiyOuQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HSjbr6jJv+P8/uU7msS/bK0NQuHXqXsf8FEgJvW+VVy3mNmk1
	vYF3Z9uY7FxyguiBU5vvBnvudZQLzwNMjSCUEhpm+M50aswJ3M1Yjikl
X-Gm-Gg: AZFdTZc1fZK0jmfXIoQyrkjY6vXRGLgCl1CelJKcMY9uUIp5gjPUV2vQ/B75T2X/BMT
	NIDgz5CZAWl3hhQazjTXeR40FIBkzo9xACAdq1/4SbABTFY/cvSHYsAmzSU3ejSqyFw9SvNH2fy
	rH9dO7p9OiD1VE1rEK+IuXyPeFFDyvO4r1forM9QtY8TkkJJ3ja3tNrf22u+WC26u53TShExIq3
	N6xC8ERlCGcAw5HRWlC7kaxeSbAHzf9h5hbDFHZYYq0l38b6tMtcRX1XAzkgV9tSlxYbbR7Ibji
	wCxs0Ao1+rlYDYvEu5FHUNjlC8z32wTUCVBSfBsGJRXiyTASoNK7jGSic/BPWUCqpcdOhcIi9PB
	PeLqnGCOTqek2/DjmsWjfN9JZpvEv1ccmlMEuy8o3kSo223nPjkLpo9sPX/ID7+R1/8+/zM0qq8
	tuPzYhiS5Ff5lMnT3LKbSc5B+jzEonTqOFuX6QFl/vVaW/AvjfjH87wLBjQTyBMkwfadB5v+TIU
	d2qu7kit+2nuUMLcLew57cA8mltPW6FRLADk4WXmzhoDJR8JtRCGy+j/W3RJUgj6S3AL+W3lADC
	ygOZlRAwpBA/wXiHuuNpC4xc4eWpWJu2v8C2XYIh/ZBWlPhM3rBq7X4YFYYlrjqKkGAAzY4BZan
	2fAyT5IJk2mfAkWAE7xLtZoLStnemp1+o60vgWiU6vK8IDBL6lRNJnL34youmQIQ0k/9GlpvZYk
	DGQVQ=
X-Received: by 2002:a05:6820:1c81:b0:719:1ad8:a34a with SMTP id 006d021491bc7-71b39554e4emr29492873eaf.67.1796118721565;
        Tue, 01 Dec 2026 01:52:01 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380b6f82sm22698287eaf.10.2026.12.01.01.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:52:01 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/5] ublk: fix completion of short READ/WRITE
Date: Tue,  1 Dec 2026 03:51:46 -0600
Message-ID: <20261201095153.1012606-1-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Jens,

Since commit a8a79eba22dc ("ublk: lift checks out of
ublk_{,un}map_io()"), a short result from the ublk server is ignored for
WRITE, and for READ on user copy, zero copy, auto buffer registration
and shmem zero copy devices: the request is completed in full.

Patch 1 fixes the kublk stripe target to commit the full length.

Patch 2 fails READ/WRITE with an invalid result, so that partial
completion is safe.

Patch 3 completes a short READ/WRITE by io->res again and requeues the
rest.

Patch 4 fails a short zone append.

Patch 5 adds a selftest covering short write and short read.

V2:
	- move the stripe selftest fix to the front (Caleb Sander Mateos)
	- check the unlikely short result first in patch 2 (Caleb Sander
	  Mateos)
	- add Reviewed-by

Thanks,
Ming

Ming Lei (5):
  selftests: ublk: complete a striped request with its full length
  ublk: fail READ/WRITE if the result from the server is invalid
  ublk: don't complete a short request in full
  ublk: fail a short zone append
  selftests: ublk: test that a short request isn't completed in full

 drivers/block/ublk_drv.c                     |  43 ++-
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 334 insertions(+), 9 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

