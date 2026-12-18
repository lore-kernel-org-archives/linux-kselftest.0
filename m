Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613531;
	b=ALUy068Xbegrgszw8qo/ooIqfHqLX5sPmfPr4jw0no+WHx+TCqFXiAOwButop06Kfypp
	 EIM/TnPoRJwV8eHhi/cnztFNRVEqzaUN5rpnFItjFGbWkH2og2EGO3Jc8ijbXCtNhUUJD
	 tBB3AGETUlSlXQjco+Gu/vqvHdmIBpnYBK8qfSL6j2OJEUwlon9BzkGWFiZiW+fPXHyVT
	 ON9xfyZvx+EwoFniD3Xw74hONekD7DR3bzgby9wGfTC1BK5tO5mBmCfl1R1/LCGjEx11K
	 GAsVSzC/90pGJMvJ9VdhY7XBe6KUReTcBJLO1feTB4YNGgIqixIpqbanBzzNyOdidkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xBn1lUlQCiWessvmr+ACHKmG1RVHTU/Zz1IOe9kA+S8=;
	b=KwT0ylR+q3WPtC8Uxblm4M0FlmNBJgMwWNsPKkrCaVPkF9Tet+zvUYktXOUmVsV1rEJa
	 S5jFGLgQn3NhVIkli4D+RNOMSEvean0Gh2/4mwAJaL1uRFAwRLyP/PdJ7qeRTUqOxPNDX
	 ty8Oq62EFhW+Lq7QC+jBjQYB6ti5xvt3B4BLgvpQDSOBH24LlQc6b4R8q4kmy/z2O4upR
	 HdQB7x4x2y9TjREBx0pr32MIUuyP4j6Ij+xLMrQ7lo825pHBNcLutfFEE7vQS265+ZxO5
	 KCwnz6mVf3LNonA+bP7vFymKJXBJvl6MQIoq5Cdj0hF5cj7vyPoGGB9+OsDsAlUboiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="e2wv4/V7";
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435B4606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 17:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=e2wv4/V7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797613530; x=1829149530;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xBn1lUlQCiWessvmr+ACHKmG1RVHTU/Zz1IOe9kA+S8=;
  b=e2wv4/V7UDkMmD/G6bFINOFH9mfE07U0i5dJkOWXb8aADi8d0wcqsdO5
   nalukbYYfpTz6RhBMFT/fGYSvSGD+DEHwO7RGEGW/OCO8umRFtRgOSuBn
   OFydnsUcPKroRDT3YQ29w3cj5gD97dS+FY6ZEhei4eES9MZvDPUGV/wgF
   ktSGrxaoO+E9crzkNN/G7tiXkyW9HwHIpddtCPB4KX3cQ1j9y1w+gN4Te
   l+Mi+S3rB3X/KvP+gUb/0/hvKl/QbIn/BXmqkE2Avbgi/+KT/E5SsjhWW
   uzMFLVrluWwSgXIJKROiRPmiyXAi9UtYZGChnjWt3oRzyPDEtCJdKU2OU
   A==;
X-CSE-ConnectionGUID: awXfAwF9SUKwIKt0tn9NhA==
X-CSE-MsgGUID: 66xueuQ2SGqLaGMdcssnZQ==
X-IronPort-AV: E=Sophos;i="6.29,113,1794873600"; 
   d="scan'208";a="37351939"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:05:29 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:26775]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 362372d0-07ef-4584-8e0b-6fb1285dd598; Fri, 18 Dec 2026 17:05:29 +0000 (UTC)
X-Farcaster-Flow-ID: 362372d0-07ef-4584-8e0b-6fb1285dd598
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 17:05:29 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 17:05:28 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>
Subject: [PATCH 2/2] selftests/fuse: answer unhandled requests with -ENOSYS
Date: Fri, 18 Dec 2026 17:04:35 +0000
Message-ID: <20261218170435.901059-3-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218170435.901059-1-jamz@amazon.com>
References: <20261218170435.901059-1-jamz@amazon.com>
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

The servers of write_extend_eof_test and writeback_short_write_test
answer each opcode outside their switch with -EOPNOTSUPP. Since commit
65bea5d5c378 ("fuse: add FUSE_OPEN_ATOMIC"), open() sends
FUSE_OPEN_ATOMIC, and the kernel falls back to FUSE_LOOKUP and
FUSE_OPEN on -ENOSYS only. Each open() of a test file fails with
EOPNOTSUPP, and all 11 tests of the two programs fail.

Answer with -ENOSYS, the FUSE reply for an unimplemented request.

Fixes: 65bea5d5c378 ("fuse: add FUSE_OPEN_ATOMIC")
Signed-off-by: Jimmy Zuber <jamz@amazon.com>
---
 .../testing/selftests/filesystems/fuse/write_extend_eof_test.c  | 2 +-
 .../selftests/filesystems/fuse/writeback_short_write_test.c     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
index d6d5de8dac275..f01e8d842c02f 100644
--- a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
+++ b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
@@ -268,7 +268,7 @@ static void *server_thread(void *arg)
 		case FUSE_FORGET:
 			break;
 		default:
-			reply(s->fd, ih->unique, -EOPNOTSUPP, NULL, 0);
+			reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
 			break;
 		}
 	}
diff --git a/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c b/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
index 14f163f954b46..3fd2f9116d7b9 100644
--- a/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
+++ b/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
@@ -265,7 +265,7 @@ static void *server_thread(void *arg)
 		case FUSE_FORGET:
 			break;
 		default:
-			reply(s->fd, ih->unique, -EOPNOTSUPP, NULL, 0);
+			reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
 			break;
 		}
 	}
-- 
2.50.1

