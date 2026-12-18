Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623650;
	b=hgk6RHxNbG6l7WEv1Vlu3e7gjhh0eWWFJJrR9nGMxE7iQNAvMKba8rYdvSbjXDhqEnwt
	 clHRGN29WjN8pTUx2Svc9ROdaDdKm2O8vN7IQmoItgBS4Q4csWTnUYQ8kLWDanue9vjhw
	 1d5rkTVd5hVcxawxtpxxv7/eZLfoNjDCZjueUAFrZqC9UPyh5WG3njukoOTucyirmVivT
	 XPoY5/ckb9gBbpShyosIzBKWahrML/hsbs/qvre/fMidYBI1+CrPCs5YcmuiZmQ/+tA4r
	 ViiNy6jm1sDLdZyx1sLFIVKRI0LnxIxrWJJYlN0eZze01AodWNgBXQk66C2urUyX6kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623650;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PB2PdmWlPYkaiTCGzdxfUhMhu8vQTilM9/WB789rrBQ=;
	b=svzsXu4i22sRQi4Lh3jb0+XNnwkdvbbNuCrVCUNcCUi7OSCb8yLf7pM58WJ7La1vEs/t
	 9KSOvjJIVcXFbH6jpU3Rn3d0f59kXpsw8x8GO2DkSMr12ka45hhuua53ruva00ocsWTiG
	 PpzhtPpltpWsf9vBN8E5dWXpDNWNVE/Ip+zojGFaAWXHuEpgbTui29clQcg0E9Zt8wIT7
	 lKfmUmInEsoN/FDWm+Kqn7+tcExZ76CTkbizqqD/ZWzmQSycJQ94CBTFLsJ+LeTLoaaYT
	 j6H+2RLGroRr8WMMw2piSrZenwdeVwT33PMMhvp0+kYjTsOCTYQFhqaCXCZi0nz5Xog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Tg6nx+uR;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43163606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43163606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Tg6nx+uR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797623650; x=1829159650;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PB2PdmWlPYkaiTCGzdxfUhMhu8vQTilM9/WB789rrBQ=;
  b=Tg6nx+uRIi7rJQGEUfgx0MqY24G2D7wCossBgHy9ZXI6hjyXCqot1itS
   zzX0B3Rqp97IK58GyWILKK29Yy66UwtWvUE/k9+KNh2cCyMhCCjwuFxtM
   7A55cWZUDwH7G+3Q4YzFad2NApFrYjrRPFnoDfluC2OWees8LbpnizQ7a
   Ch0zuh80R7kympgZV+8DinaDrWHFqMfQvz0/iOtPNvtHlyF/X27AmRZ+a
   JD/wDoO1Oxj7wfpt05s0T4nfoPHfpB3yFNm4qxyyOXifr4Fy3YcNDKsgO
   Td25QMHDpMW1W846/Qyx7cYwqg5nsFQlTyZ+sT7185uc4gFQ+j4rm5jrL
   g==;
X-CSE-ConnectionGUID: pirbqlfETQ6UkR8Ta7NvVQ==
X-CSE-MsgGUID: OiHAqC2CRySQJMYY3R21Yg==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="37235701"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:54:09 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:30392]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id cedee834-af67-465e-bed0-c89c5103c51e; Fri, 18 Dec 2026 19:54:09 +0000 (UTC)
X-Farcaster-Flow-ID: cedee834-af67-465e-bed0-c89c5103c51e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:54:09 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:54:08 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Luis Henriques
	<luis@igalia.com>
Subject: [PATCH 0/4] selftests/fuse: use a shared raw /dev/fuse test server
Date: Fri, 18 Dec 2026 19:51:35 +0000
Message-ID: <20261218195139.3074303-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Three fuse selftests have their own raw /dev/fuse server. This series
moves them onto one shared server, fuse_raw_server.c, so that each test
keeps only its handlers and assertions.

Patch 1 adds the server. Patches 2-4 convert the tests, and their cases
and assertions stay the same.

  atomic_open_test.c            920 -> 725
  write_extend_eof_test.c       475 -> 390
  writeback_short_write_test.c  443 -> 353
  fuse_raw_server.c, .h         new:   446

The libfuse-based tests stay on fuse_common.c.

Tested under UML with KASAN and lockdep on fuse for-next 485cabb01826.
Each test gives the same results before and after its conversion.

Thanks to Bernd for suggesting a shared server [1].

I used Claude Code to help write and review the code. I reviewed and
tested every change.

[1] https://lore.kernel.org/r/bc89b0d6-73e8-4db0-bfc6-f4aeecb9b847@bsbernd.com

Jimmy Zuber (4):
  selftests/fuse: add a raw /dev/fuse test server
  selftests/fuse: use fuse_raw_server in atomic_open_test
  selftests/fuse: use fuse_raw_server in write_extend_eof_test
  selftests/fuse: use fuse_raw_server in writeback_short_write_test

 .../selftests/filesystems/fuse/Makefile       |   6 +-
 .../filesystems/fuse/atomic_open_test.c       | 673 +++++++-----------
 .../filesystems/fuse/fuse_raw_server.c        | 348 +++++++++
 .../filesystems/fuse/fuse_raw_server.h        |  98 +++
 .../filesystems/fuse/write_extend_eof_test.c  | 405 +++++------
 .../fuse/writeback_short_write_test.c         | 292 +++-----
 6 files changed, 951 insertions(+), 871 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fuse/fuse_raw_server.c
 create mode 100644 tools/testing/selftests/filesystems/fuse/fuse_raw_server.h

-- 
2.50.1

