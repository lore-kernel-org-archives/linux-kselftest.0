Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196434;
	b=ChFy8gZfP7PwCp/uilF7vgozHE5BBquNUI1sgC2HrpuMLbB4qzE18jwajt3j+1u1cZGD
	 wogNJttEFWnXdtuo/cca+JjO2638zkMng7FjttGNWw/PGhFKaW52zRGxiFEesm39LpBJg
	 lq+RiTQVpsCMGFlhpiDAAe3xCnz8cO5zPd0jEQzmrQ3FA8LoNydlOvBniEMcFtvBJn1b1
	 u3kdMDvXspfHLaaTgtqROxl4QscCTryytqu32MBxqqjVM1kx91s30OJISAQSj5K4UNgB0
	 Vi1wRo0WjkOmBXppmxyy0ia/8YL6hUTnH1WZjLjPsQMuu3JbXrWQ4im9mkNwMfidx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EuGc4SEEbFjpqYgbz5oWASdETOlzHcZ1t7B8We9ReeY=;
	b=trGER0UEarvqBpL6gyVZSRRN1IbufLki1f94/RATPGm8Ua6vr4LDToCGhsEz1UYANs/g
	 q8yMGqvOJiSeIrfV2ZZvr5rvxOvGDen93rLYKx0NHBa1LxrRGOVoEYn/qZEv5ogrwgHiD
	 zL55ZLeFyIsFbEubSMDUorP6/LE6UCFNWzb2rxYnjwNo2+e/FIgARla7IeVBJVw98eBT6
	 ozrZYNgOJNk1o4hP/drO7hl/rW5qFFj9U3JpywYQjDamB0Bk+/tqLOJ/XWzG/ysAjKA3+
	 t20ou0VA/OIS0Od4oDPonF9WMMVds7xx9cSDWpkfPkQS028eYFsF9UAlNhSpuORzgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phlNMDen;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4201606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4201606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phlNMDen
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-844a8bf7e25so7108339a34.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196432; x=1796801232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuGc4SEEbFjpqYgbz5oWASdETOlzHcZ1t7B8We9ReeY=;
        b=phlNMDenvZ2JMdNVyNj4jdUOYr5JCCt3ldgEZ4QUkiB/+hW0mj+NZGR9u71aqMWlnK
         jwUx8pZ0Mi8MVUx+GcxOxbeyzb9Sw7FREtDuR06uemRbJzDBYZADobX3nGvFd370pern
         ZCspF0fr4vMThrQX22gxBtfd5UZ6hBFZu4UUf/cG8gXbYsqi2frJZxMoi9bJpvHYGss+
         YFUFTciz7VZ47pKL/6um3pjGEGLjbMr/3Ie38Q33d4Ddp5Lza/R2c7nWGE+3RBPTj3g/
         JyyY+VRijZXAfJiZ4XFLgXukzUri2ovUKgoedzYYFTvI7yzAh4HD/mM8kON+8qrYDeqA
         GR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196432; x=1796801232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuGc4SEEbFjpqYgbz5oWASdETOlzHcZ1t7B8We9ReeY=;
        b=GsdDskGb4lQSTnhx0OEwVbalQ+rN1DGurxsOTPeNtc85FsVs84NNOq1Cj4WozSeJ2L
         B8usD9HZQhexpikjmzeGJizvEoiKjqh4LU4bxt3cof7T1GYwCExk7/VSc/jN/vIplX8f
         +TqHioA14KgxNADT50dyHQYWoyM28lmq6HIpDhF0J19yyfVKNxCdo/dmyQib+xxBMRF5
         n/37/94tDzy4StUQeNQgr+tS8y+RGHlqWUT6rBVoViBpUGI/jjkuPL7UjVmyiz8clcfe
         GozQqG/aY/kVtFjlBHq26OorQJ9tdsDvATIc6jc4ciGLg4E/iXpa/4DUln3BIzis1xYV
         v+tQ==
X-Forwarded-Encrypted: i=1; AL+hErFeoKLkLFRX7OlMSn1ihm8bzBWR4MrN+Hjc6jk7sOshyyG+9/O3+lcOVWEVvVmVzy30IL1+pTTYFmBEAUZSvKU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UHVBwALsEhstzwX/yHAkEMYf1VfBHX4TMVxcBKCoMVgImiZAa
	9oxNDhzSuYXWmc3zP3qtBc2U9Xi+bb1yBn09hdotS2dTvhXkRvb+BaLd
X-Gm-Gg: AZFdTZd0BhBmLDQPpqvozBY3BvxXGE3jrH1wYdmA8G7U2TuppW8OJ8kx6L+D0rZdeMU
	5+vi1ZsHubbVezuOu99OHxgEbg+VItioMWIE8/s6/1uVOiT6JNVxje6SNxk/VYqfH1SLEH+2vGL
	hz+p1FIb9WTZXlfZFe6KcRA/ibaKmd9cufmBNM18J0YC5w1YDJ21G9xkXGjCG2dYB6ik9zdQdMJ
	lLyvYLMp3iPIQMLvDPJRLKyc8vRfKv9uX3OVINA6iaqwC8ujNFYkdVOJSWr+SoWmKhTKa3whV9L
	j9Zz/SdIm76qsr3Ijx2US5V+bZ2nqV2OTmoA7T7UuVFO7hgWeLFLGBJ/ssyNcdKKX4LulliCUoI
	IWZHJdMj9UonOk1OderDo374CL4iw5CKBHBK6TJ4WYNDgYNudgjgZQP8mvt0LdbTFyxdtsAtH9I
	+EhVaEXP4tGzKscEhJnK+4EUoipPCQ17Bku10O2+KC0kbuEYilpI2d1siIcFfr9juBmQez1rwkX
	ATSyEqjaQgPT7jPwgjxTGukYlOKqi5B1/9toiDghEyMMNo4T1AIhINAiVgQ5MzjAUmr6jtwEnpd
	x5g3lbTnvFRHswmma13Fj4uBI1eMML74bVPrCwNd9LJi+m4BbdfdTjaymM/igTRhfWS32PL4t3e
	NrCdfha+oKKmdHFsj77BWC/iTldtqOQEzCOr0RtYYsxEe0ezafFawHX5t6A==
X-Received: by 2002:a05:6830:4490:b0:862:88c6:1843 with SMTP id 46e09a7af769-8631598542amr40269887a34.19.1796196432617;
        Tue, 01 Dec 2026 23:27:12 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:12 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/5] ublk: fix completion of short READ/WRITE
Date: Wed,  2 Dec 2026 01:26:58 -0600
Message-ID: <20261202072705.1288588-1-tom.leiming@gmail.com>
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

V3:
	- avoid the goto by moving the copy back into the if block, and
	  reword the comment in patch 3 (Caleb Sander Mateos)
	- document why the short zone append check is needed in patch 4
	  (Caleb Sander Mateos)
	- add Reviewed-by and Tested-by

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

 drivers/block/ublk_drv.c                     |  68 +++--
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 347 insertions(+), 21 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

