Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257965;
	b=K6IQA+bEmU/oU35Hq1YbXFwElkIQokJaE/zVbSVktEQqlvhJn2RPQAKhUDWrxbdhiaxl
	 pxEZio1iy0VzC6H+o/e80x6n5cN8X21DcWNm1oU2pUnHBrSXOIZIBHkytqhVxCCsDFoUv
	 JiSF2X2K/3AfgqgtTXcx8MIYE6oabt5ARfsvls7eYNENtfNh/PJDlitxfumtYDVhNew0Y
	 CNlo9gZhUx2xPwAuW7huEAgo69uhnpsT4JHrNVeOEYRr5lGr7kiTn/QIXSUGEaxYcPh8I
	 hytB4TBAew+saxxJBs6G9mxCBz7uPFTLogf74cmgf+/5bJ0uOETmFb2ICKNXuuI6VAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=noCIy/rASx6yam9iYOL1Kym1/28xUfkG2xfn+HkeSQQ=;
	b=XM85KplXeZAexRe4RPHifnrq1cgkEOdOcncMf6SvCofWDyDbR8j9t+piDQVwdlAB7Vvm
	 gutrfv5Rj5/1Evelf0zUewjVa5HqtwJC+2qI0AC6vCZSrey76u67XN8Tca01c8UXvQJuw
	 lgFJe/kVz0+swsu9kCu8cAxNwTXDmqdDcHczPtwFKdL2eG40REexPVm06o4iE3GPEqLdJ
	 K/xTK9smFu5G5q57uNkojOUy9kvhuGYWt76Xu/SYCzFY6LfMfeU6XWz7Tya4nKRqBHTdo
	 OGPyeSXlsaMzWxPpXVDzQNT1XgowZ4smwT5WkhffqzUtL7XZ08dhpQPSeJpbuhEvFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuWnGgeH;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22509606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 00:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22509606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuWnGgeH
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-847ac7ccd85so7675694a34.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 16:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257964; x=1796862764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=noCIy/rASx6yam9iYOL1Kym1/28xUfkG2xfn+HkeSQQ=;
        b=QuWnGgeHDdyN6UKTv+BgDbkg5F/z/UqLkTSTWuG8B4s5OA5rX3xUtKeVPhWkB6708j
         J3BVLWg279quhelscTvYecXvzOJJDBUliDJjhT1MPfquPXDeAyVS/ZA73gHYIQvsFc0s
         5fZVEifL8Hhu1kzqxrW/kzod/y2bwI3Q4M7/SgnS/93oYvFTvdJDfd9P//5NArkQ8Jp4
         p1kBZkiUD/g7Y+TIxG70eQnUJHQRsaUInlm7g1zXDuE7JcAw1NkzZ8X1GeQR4lkSGXdZ
         mWQraZ+rHMaWQmTcViYK/YaTdgkhLB6Ctmqrg9tBoyLIiVnkFEqOc/rgkV/AdK2URtlq
         wAZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257964; x=1796862764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=noCIy/rASx6yam9iYOL1Kym1/28xUfkG2xfn+HkeSQQ=;
        b=L1zJXtoNi1lep+KAFTJcm/j1NSyjqNGx3cI6drrRZcKZf7inuSNuoYD5lqwswrXYsd
         E8UtMCnDd0mV6EIs4teG0wj2OmFMc/0GY+42XF4FeX64aY+z/LsIDcmKaRh+w7UtBHSI
         aVr3m7zipWxK3gRo1x+MFJ9zWko1TKpQRGShj8ZqAsqb4uOWsbRlxsCPVyxpq9d4ClPp
         l3pVeTtywBioTBkEecqWIHNKpAuNuiaU/NBa0ADLqAzWUmFWDUGsONiSGq1Ny9HdxLUc
         nHATrBi8J4H7LWyzvu1fRd7NEfU4QwWg9JHUvFkED9XOF+BRoB7T+eEI4J8olLDKHVnd
         pmRw==
X-Forwarded-Encrypted: i=1; AL+hErHHVw9OzHy0dDOSTRiOoHcAJrXFEGBX4iUmq3k121Zly7TnQykg5eZL6sc7//ECbCyETV9PHModC2tO3eDkzws=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MqZ7VME9PY63ZoILnICX7qzIjc+Cxo8sMEwBtugDQsdL/7F0/
	kbfJltcj06CJ3kEa7Ntcf4bg9LUK5wAsPmuluzhvmUH2BrmdOGOc0yNp
X-Gm-Gg: AZFdTZcEiIYsCqIG3PV7MBVo3JBLST3rpEd4H0gTWt0zFMYwMPkZglWM1nlI+prjeNN
	SQXBHqOkDfOWtACpleDDymb9j/o+x1yu1qO2HM+YcHlqCEaoY0XJEho6aXIembHfq0v9BWUpCtT
	flp1BmPwQrFlFC2JtSnkYOyJVEZCE3UsR7c9uzPYcqY2cs/ObFMV2KhO5OIJhwNum27LfOG4QC5
	5nBhRpPaHODX0c5pHesldHNZvUNr8LO4HWwvT6WVy6kX/iI/Qx2VDelgon6ATK2WBd0b3AJcBhx
	XIAfnnbyEhJXOcywf+qimL6gVPoeRQNAf9bsgR822peU2ank+ya0dvLYZPZQhwtn5ncFr5PbH5+
	FbNjCGSqrIxWttWTLl8FSnjizNcoSeC05GgZBKQDogO7CtxdNqgjgWz42nkj0E8F8Zp5LIMKjeq
	toUXzR3haHWLTuYSB0B8/kGpXNL1hPZCbMZT0ihJZQN6hCe0AR9qewCQMBdyypUmri1UDnA/7VN
	0YJEScAPTECR5QBboAA6tRSNoM15RUqD2+RHRde99fef/5QqbzcXPBC67aJsYfaAOudG6FyxInR
	khtIkbv7ZLw1o1vA55zE7siQL4xL5hSA2sfpgslPJ8K7ymIGf45En+DCT3aR5J/f9daYW7V0Nhu
	GyesysWbhgGLg4ewD7IAmjz3uIhXsI/3QKnHS8vWiMCjo1y5dK3KdBv0RWQ==
X-Received: by 2002:a05:6830:a208:10b0:863:3892:70f1 with SMTP id 46e09a7af769-86338927985mr24799106a34.27.1796257964136;
        Wed, 02 Dec 2026 16:32:44 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm32213309a34.22.2026.12.02.16.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:32:43 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 0/5] ublk: fix completion of short READ/WRITE
Date: Wed,  2 Dec 2026 18:32:29 -0600
Message-ID: <20261203003236.1514775-1-tom.leiming@gmail.com>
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

V4:
	- fail a zone append whose result is larger than the request too,
	  in patch 4 (Caleb Sander Mateos)
	- add ublk_req_is_rw() and ublk_short_rw_valid(), and check the
	  result of READ/WRITE after other requests are ended, in patches
	  2-4
	- narrow the scope of unmapped_bytes and fix the comment in patch 3
	- drop Tested-by from patches 2 and 3 since they are changed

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

 drivers/block/ublk_drv.c                     |  85 ++++--
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 362 insertions(+), 23 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

