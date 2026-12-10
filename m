Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888619;
	b=s3hy3VtcENiesv9rIkk2/wTYBjjDjGTBSneKo5tDXvohu686xDhVU4KbIPITQoVKyXmC
	 95NairQ8ME16+XXoI0eWhMT66IwPtU6sNzF+3nTwsCNTJ4XNe8F6FaIJdh8LtIsdtAstd
	 rb8vIGPNeL24YOCaeZRoXRJJ08k4U/fQ1HYS9pMXO4mlZ+HGmKXaSYnQJwtBa7Rz0lIGW
	 /Zy8+9ZAwsQpuq1qsLggkXUTFjzh5q6vQohE7rTTYABAdtxH0C2k8QW+JFutzDzNMlMps
	 TzaYJ0wKw22Za1LNi274mEhXIgMqGySIsBCJw5QEZWOpYLnKbOOXSMBcOuHrRfK8fXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888619;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GsAB5U9Q3ymllrT0Sqy9uhzsYkY206vlQupA2JWSYAc=;
	b=IjihOvntZtoHyR7wk3V5a2pTYol6GVmVt3Q6ogbYfKRMazOxf4Ywsgna7VtKCU14y8jc
	 SV5oGuUajVkJmJthPD1IWZiMsRPPYogCXDXW7RwYahQ5ZYn/9md2RRAKza/G5SC9I4J6u
	 a+cWH4cmgedGY/pLs0JDs/icfdE+4wZ3+vn1G/OBnQhHegUWEXGBr8L0tvE/hp4ulPsm/
	 cxoITffnTTM6zG0D0Oouiqf83r1DqrV7ODWuk1FDB0j8sEdNyKRJgsSiaK9NO1MyeLpmM
	 +JQqE/lFlR/jwUVEuHxjgZby7UQLMPskJNRuTj6wTF9bBPsy7GF6hFNmRnNWbuHJSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=geLA3bqK;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 415F3606A334;
	Thu, 10 Dec 2026 07:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415F3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=geLA3bqK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=geLA3bqKBVhmra/YZ1hZ9SqgrI9Z5l0GOJ2MiorBGMhB+cgGeX42L9AO2YjZEeq4isionEDUmV1Dm
	 R1J12lxiGZaLWhkqiYItzMNKs/PtgU2fb+v3XAnUBBWr2R9KXoGVMmQ7d91/NDHOrT+yxG3xq14E/b
	 uNt1NhxCrz9UtPVU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b1a581f962-df0c2;
	Thu, 10 Dec 2026 15:43:30 +0800 (CST)
X-RM-TRANSID:2ee96b1a581f962-df0c2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1a5805f7f-7a3c3;
	Thu, 10 Dec 2026 15:43:29 +0800 (CST)
X-RM-TRANSID:2ee96b1a5805f7f-7a3c3
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 0/2] sit: use gro_cells on receive
Date: Wed,  9 Dec 2026 23:42:58 -0800
Message-ID: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

sit does not use gro_cells on receive, unlike ipip, gre and ip6_tunnel,
so it passes up only MTU-sized packets when the underlay did no GRO.

Patch 1 makes it use them. Patch 2 drops the sit exception this allows
in big_tcp_tunnels.sh; that case fails without patch 1.

This work was done with the help of an AI coding assistant.

Haishuang Yan (2):
  sit: use gro_cells on receive
  selftests: net: big_tcp_tunnels: run sit with checksum offload off

 net/ipv6/sit.c                                 | 10 +++++++++-
 tools/testing/selftests/net/big_tcp_tunnels.sh |  5 -----
 2 files changed, 9 insertions(+), 6 deletions(-)


base-commit: 9bdf19a2c2479b79c9d11a5390d793f57287cd12
-- 
2.43.0



