Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613487;
	b=CQcbF8HD4vwdkfoEYTf//AldVsC/R/nbcaIGlallC3PctZjPfKatT1/uYZc6ZAjCNi8M
	 Jdp1KxrRYl7FD4unr6M8Vdawb0bjX2vlBu0tnpR+utdIXYlqbZ5IkOj28IbpOiIeEaU0v
	 rXv0ozvvh/O7FyoxVQ4PCQt3qXYDyFuk47DJ7Pt+iALwWcPl8MHPn2tcPIgk/ZGFba5TH
	 rOJmamL1kDPHXdnd53Ou1yB98Iht/L26Kc9XqIjTj7ITAPODFZ0OU9adad9lHcOIdWbtf
	 TCLRPVx1Aws9R9AQeznRwF2PpvICvy0QtZ3HPd0M1VY90d5Xu5BuTC6E8t/X2WKxUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613487;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=dr9b+sc9UfRrskWnEG/ULASu4qkV3HZRMJGQ4AaHZaQ=;
	b=hsnLKBvDE4i6/yewQBHTISy5U6AYXRypQQJTCBGL2Wdr37GdG054df3+zXa2+RDWlQ73
	 7ej4ITg4927b0yQcWNBJ4m62KhMsw4K6PkJuJyYouREYR86yiZGaDv2yGrgFQIr+rT9lB
	 6Dj24rowaoojyd5mAmCbrc09LxxBzy2ZvORx2ZCQnR6isDeo+3XoEEcu17Ox2uxPnfesf
	 muTMbDIo8bZHwAnTg8uSW6SacdKE6BkQV706Z3j7cDzMa1Avx9wLGxVpdpOO1nwXcxMyi
	 4kykH/Zz9k/BkT7m0tgiJpmb6D/MN0tWGQT090Qt1a49Ogz1weHRYrlaLM36vdP2Kwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="jCagFI/l";
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0043606A33A
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 17:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0043606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jCagFI/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797613486; x=1829149486;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=dr9b+sc9UfRrskWnEG/ULASu4qkV3HZRMJGQ4AaHZaQ=;
  b=jCagFI/levCjeUSguBxnPsvagZ+dq1kPLNHeBCxSpPfAxEG/J6QlVGHh
   OWIkSI0YA9Lr16ueJueHn+ZpxG/5+eISOtf9Pwzd+32jGk6gf5uoGehmj
   CIvtfR7NIyVJUQcmRVaCU7OZRcLSvMkCW46sGnlmBTdpCAXAxbOMnA/dv
   QZqN6K90YNPaZO/A9SiqYx1pm2VYzyU0+YphUDCaUFcPCso2WdTIiWNNV
   4RI3NK0s//KRqYhMf+BWqQBA7noVkVKtSjwuLmr5mIOdJ7hjtev+yjYIi
   jMIWKBDCRWfx3HVoWFdd6NaOrzAryHmY2Ex8wV6MpnXChb6wlET/PMLgW
   Q==;
X-CSE-ConnectionGUID: OUduFnJ9QISa9gMubHYm+g==
X-CSE-MsgGUID: +37yMjUzTo6QDGTCjB7AwA==
X-IronPort-AV: E=Sophos;i="6.29,113,1794873600"; 
   d="scan'208";a="36902899"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:04:46 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:8270]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 720674aa-41f6-4b1c-a2b2-cfe8b8e7de7c; Fri, 18 Dec 2026 17:04:45 +0000 (UTC)
X-Farcaster-Flow-ID: 720674aa-41f6-4b1c-a2b2-cfe8b8e7de7c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 17:04:45 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 17:04:45 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>
Subject: [PATCH 0/2] selftests/fuse: fix the FUSE_OPEN_ATOMIC selftests
Date: Fri, 18 Dec 2026 17:04:33 +0000
Message-ID: <20261218170435.901059-1-jamz@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Two small fixes for the fuse selftests in for-next after the
FUSE_OPEN_ATOMIC series:

1. atomic_open_test.c was missing from the applied selftest commit, so
   the fuse selftests do not build. Add it as posted in v9.
2. write_extend_eof_test and writeback_short_write_test answer unknown
   requests with -EOPNOTSUPP. The kernel falls back from
   FUSE_OPEN_ATOMIC on -ENOSYS only, so all their tests fail. Answer
   with -ENOSYS.

Jimmy Zuber (2):
  selftests/fuse: add the missing FUSE_OPEN_ATOMIC test
  selftests/fuse: answer unhandled requests with -ENOSYS

 .../filesystems/fuse/atomic_open_test.c       | 920 ++++++++++++++++++
 .../filesystems/fuse/write_extend_eof_test.c  |   2 +-
 .../fuse/writeback_short_write_test.c         |   2 +-
 3 files changed, 922 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fuse/atomic_open_test.c

-- 
2.50.1

