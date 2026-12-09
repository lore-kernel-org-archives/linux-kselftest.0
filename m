Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791715;
	b=WetEOHSYr/jogjZHqE1S6coWQABVfkELszyDP30g7zBYQM26mApKTkRTl/UdCQFjI6Cy
	 9NBMlo2p5aOlv5Wy7EwJG2YRdwCsPi6zWztqU03D8DlpRTB8/FFD2XeBQucLin+51bYC+
	 pP4+qHaJqMoeaReLASGFlAGlyFe+h6d/zUtV+RzEug2P2yzzU/qDGCRpvwsk9GRKfHfrk
	 lUIXmOtkLt2KJkrejFwZBMSUmJafAZv4p5bGh7RcIcNtRLvPRAT2JtkEixk6c84UBZAo/
	 L1U7D3y9lDR1SNYSvHWrATe3pTNa0i1PgSWu6h9LOXA1pDDzqb/oWBoYalVejBlQUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6ao8Pkfi74djfllWFvFbxZYr3pHDLJcUzfj8GDuC/k=;
	b=Sdwja3C+vXdIorwyrUse4OvGa5Kc45r7mOopFzQMnOBL8yjpHYGIOMKdJ8l+EriO+UTw
	 zHWs/tdf/sjb2dlYuZ318DemOwmFvzitcNp2/xKmixm682Fqo0PZDv8I+8U4lXgCsIXXb
	 EDoBqF0dWX69A4sRCx6ANvMUH5hkN/q7HmJeaVnD6RlDK3qHtv+DkXeWs3agGnPzgtOFA
	 i1k0I+m5aa2dxFntMbY7991f7rshQhed7Iel88Kuq+8yzskQmjMxXniiL3OmNBfOHOWlp
	 RvZQTy21F4iz9kX7U6+M3nYx5jUq6+HFCrm57cJjOehG7ZN91HrmiyOrNCqMmld23GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdqfdEzR;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA45606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 04:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA45606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdqfdEzR
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-716c0217635so782680eaf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 20:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791713; x=1797396513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6ao8Pkfi74djfllWFvFbxZYr3pHDLJcUzfj8GDuC/k=;
        b=VdqfdEzRhw614w64CwJhVKjv+6I7QJnJOx+tassUfOLa2Qe0AAVIRvfGYjlRi/QQIv
         G+u6lK35nF5wmdG6LnVordH65jN1tA7V/LqW9wGEKl6np8V4NGOqeomH40M8pWynrW9Y
         n5ZobZm/Is0yd8dXg9Q+F06U45zd395eqhkWgaWRrpszGrmsQwcrs1pHmtZUYlZgcp/2
         ORdIQMPRxA1HIUe2rGrdmCMVGsu/KVeFnR0pk85P+xquRMZjxoiYEWJwnPG1o6HXCXhA
         6CyVBpBuUCjWHGHVQFMPcPzCUO+20SLySURbfVjP5Fy81eTHBizglpSQIgXg6k3A3CDs
         PvvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791713; x=1797396513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6ao8Pkfi74djfllWFvFbxZYr3pHDLJcUzfj8GDuC/k=;
        b=RBRcRFwGFJwRAgF7cKa9kYBwppp7XeUJTVbhF+uOCWlq6ZIc7FsNQqyvsO3ZqpHEsK
         DgiYw366/qRZS+tdlQeuyA8nU7+q+rhi1SIDNhnMRXE2UsE/SvLI/gRam19tu9X5ctwV
         4RBmLwMsdkqsX8yiT9M6SU49TOCpwqM5h4JimyHlF5KTlC+kAgy1LtBpm6oaBYuqetwJ
         ApSn0FbNwezbAlBcPZSTuNDMY4+vGiD1fLo3QGN+S4q6MHA16cnbqDPkAl35gVHB9PDO
         om2XaXtMfA+yDADQxfQvUBvKMNBwhM49qfbKgssQCXcOKbbQs9rXKYZBf4F2gG6Gx3Ql
         w7DQ==
X-Forwarded-Encrypted: i=1; AL+hErHpdhZdiZQLPeineB/ENalXxuToye2dkYZBfFefOTqWJVxlIsB+5dyS71w1qlRcPyE7JL//VLry6ZoPvufiFk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nZaqiyZrpUaWSmqzVLcfbqSoQzhnhjDQCCfHIi4aG8FLUqrXU
	CcsYJbSoTf8ncP82aio0/PyiVigr7ZRiqlet3khRr8yYczegcP+fxz7Z
X-Gm-Gg: AZFdTZc+Vp4eGdRAhsmdftMo34ucRuX4WbYPypjYsfVD678nFDR06YJr5Sqflg92o/n
	R6tSps9pC37sQgijh4Ecpa9lYtDNyt6jM52xYIWdWwVHXCM9uxLcFomuCj4XvD8rznXzJmejX5b
	QMsGy66KA2CRY7/vLZ6tYgGtgWeUU3AAQJNOwyb3qBBb7j3+EJr2Hp7b3mOYWG0n+qGWeRpp1vV
	h2LZrfrZ8cvhUXfBZbRF0rVsgZnAfztyvhrzwWGZAi38QyuD4IGT0Kto3xgCx+60MLSm75Sfp7e
	9fmtIwhK3pLxm9J0YngVsIIYVd3DjKG/kD2qA+XM4jY5PhA31O1MCZOdyReSPXA9aaU9OtkOKj7
	tsEBcPvCvKWgE0NzyPxwcrOGO9+UWpzCjyz6UwgFgHY9BWz86KhICDjIfCFkuOHE7GQESiEzUZg
	tR41q8zQ0AyKGNsPns1Oog3Tj9vB46W5qjRhusdcfjloLvyNb0nWeBlNYSr6XuppZODxws0W5ue
	lWRdZfNu7nedvYBg0slGu96ZH1BPc/mXi74UpKGuHhjeI/ukH0XOSqIoM075mFhnD6MP1quRoav
	V0sIxzP4p1QqJDoKrMMp3TS2EdVMPiexIgCLsc+Nkv7pT+dYZIC06poJER+0u2dKpNZIRccevRI
	hNF4bECButG9N2jUnuAeVrsEG88Slk/Weg5UWX6QTiQGnL5LBhaAP2oW3og==
X-Received: by 2002:a05:6820:2907:b0:6f5:a844:b12 with SMTP id 006d021491bc7-71c1b0b712amr3015075eaf.57.1796791713342;
        Tue, 08 Dec 2026 20:48:33 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:32 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <ming.lei@clyso.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH V2 0/4] ublk: support logical block size bigger than PAGE_SIZE
Date: Wed,  9 Dec 2026 05:48:14 +0100
Message-ID: <20261209044821.1293652-1-tom.leiming@gmail.com>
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

From: Ming Lei <ming.lei@clyso.com>

Hi Jens,

The block layer has supported logical block size bigger than PAGE_SIZE
since v6.15, up to 64K if the kernel is built with transparent hugepage,
but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Patches 1-2 are Yoav's "ublk: honor rq_affinity on request completion"
V4[1], which takes feature bit 21 and hasn't landed yet. They are
included here so that both feature flags are allocated in order. Patch 1
is rebased over the short completion fixes and the quiesce cancel
change, without any change to the lines it adds or removes.

Patch 3 follows the block layer limit, makes sure that max_sectors
covers both one page and one logical block, and adds the read-only
feature flag UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the
limit is followed before setting parameters.

Patch 4 covers the logical block size limits in the SET_PARAMS selftest,
and teaches 'kublk features' about the new flag.

The series is on top of "ublk: fix completion of short READ/WRITE" V4.

V2:
	- include Yoav's rq_affinity patches and move
	  UBLK_F_LARGE_BLOCK_SIZE to bit 22, since bit 21 is used by
	  UBLK_F_SUPPORT_RQ_AFFINITY (Caleb Sander Mateos)
	- fold the two max_sectors checks into one in patch 3 (Caleb
	  Sander Mateos). The PAGE_SECTORS floor can't be dropped:
	  logical_bs_shift may be as small as 9, and then max_sectors
	  less than PAGE_SECTORS triggers the WARN_ON_ONCE() on
	  max_hw_sectors in blk_validate_limits()
	- cover max_sectors smaller than one page in patch 4

V1: https://lore.kernel.org/linux-block/20261208102350.744321-1-tom.leiming@gmail.com/

[1] https://lore.kernel.org/linux-block/20261028131829.45803-1-yoav@nvidia.com/

Thanks,
Ming

Ming Lei (2):
  ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
  selftests: ublk: cover logical block size limits in SET_PARAMS

Yoav Cohen (2):
  ublk: honor rq_affinity on request completion
  selftests: ublk: add rq_affinity test

 drivers/block/ublk_drv.c                      | 87 +++++++++++++++----
 include/uapi/linux/ublk_cmd.h                 | 18 ++++
 tools/testing/selftests/ublk/Makefile         |  1 +
 tools/testing/selftests/ublk/kublk.c          |  7 +-
 .../testing/selftests/ublk/test_generic_19.sh | 49 +++++++++++
 .../testing/selftests/ublk/test_params_01.sh  | 27 ++++++
 6 files changed, 173 insertions(+), 16 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_generic_19.sh


base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
prerequisite-patch-id: 46482a779de204cd0fe467f09e49cffcdf10364e
prerequisite-patch-id: 5f94901c47a7222350bcb64862a84b0f1de7b966
prerequisite-patch-id: c94841b21d9fd1e78dd4c6a1fd8fc7a74bf8dab6
prerequisite-patch-id: 182ae5059fed7a64089dff8ea56cc6d41a466b48
prerequisite-patch-id: 8da03edddb06ad0bcdf478c3c9dfe6eaae0566cd
-- 
2.56.1

