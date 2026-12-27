Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392181;
	b=HrpacMLoNllhRecqWUFu3yOt3NGCySy4/4dRBBnYJN7RyeWZNUUKUtSqV+1qsHAm3mZI
	 N6VGH6qwX/ile7UTeizdATKfEP1chgSaCJ+r+8OGDDypcVNLKHxFEasbhfPjCVfjEMv0C
	 WoNkUU7UzWy4OExD7/I1wmvXELx6AhzRvbKQOQiUOxHJeAofVc+dSKEHtsUGsmniuHNSb
	 YNRWMX1LQHD1+8QnNQlCorzNRjFost4d123cCt6KdmzkiSJWezDtm0/aPKIhCfqKv6gS/
	 MIz8rG2r0qjagpWl0dOb43t8/QmZvOAwrjSBj7FL/R5mkUwhYIBSgG/gqd54V4L7U+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
	b=3kRdKuCRA9cHJZCzdOmY1pFgeCz1T94geh+D/1sVXmHXO9ybmx2Q8vOHT6TiKcK9REmm
	 yBI0ZFn3RWhi9JR4HQejMl4L+oRGAGYg2DMelsnCxSi1WUOwYf2WEtxCHVkjVNmsiZLKi
	 YdfVaDAf/ETlPKteWJgrVZGNrNypX/JwaOgEZ4OMatkJnysx+fxapo+NmbDEyzxZ+/6ca
	 2RafU1+pgLEeaDivvteZkllz94/o2BM5dQWrznQqoS1fEOauiqqiT3UNs9UWQF5I3+mYO
	 OM8rYVqR3qsgfziKCN8dCfusHPfHjPFMUAFK80yjGk+KbZbPqZASuhLWjW2+XggFJUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F45606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2239971b3a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392181; x=1798996981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=sci5sCH08t60W4t1WwDKeXtwk/RH421kZNL0WJrltdf1Q2euNQ5Vua0O2QKrwhVAC/
         pPE47QWrp0i+fM6UzfKnboW/zlSjd7daUdXMJcJ7MKaN+cjXdOJQKwqHjtLimo2E5JON
         0V4lNRcWbJQIR+lfxnZ9ee9PqjyrgI2BmCCG7d4MALobzUrCPeJpuUVY1XQt84uHqvRw
         LVNTT/FCKiM+GEeZGL7J4Sgd0Zj9yxnP2GbTLaxtkyQUF4Ah2k7GoncG604UxlfJ8S5l
         SwDZU4yPwPJUflrhWvhKQ+/h1Wbe7HEk1KZyxz2Yn37enjQHyM5sGlD/1ntLzsA2cB1G
         eAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392181; x=1798996981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=Q9KMBBNDfL321wOxuXUKd7f6aw/3Mqwu1oosOtK5uFkqVJGECyBKTitorcy8PtP+SC
         ZgI48uh8dGgXTfNFzkjJcT0o/zhZeKXokxyzbjZHmNi1i808cQzgnLkbaz9i6LFte0Kd
         pQrJNTHmuMm81Wrz8QH5OULWxbK4bECbg2bkdI24VP2o2meXvEhUGU6iENCHlpYpH5o9
         9+qziMjcOZiPlQDZb70R/LPazMNAVYyLv7HDnvkTaWEK3XERjcig+1rLd0EylgD3fD0e
         gNugwOPIs8uLBsJR817zbhZSf/F+n7aBq4wMpKAj4W1NxfuSqgYyhPhGYgm/8dGQTK/w
         5gtA==
X-Forwarded-Encrypted: i=1; AL+hErGFIzP7WNTG93aQSgpCM7dL0N7WbXI6slXdCY1UeyEGIn39e86D7L0CvjWA/eKXOKmrtJj6BF86SgvWsTq6pdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO5oLZUG14buLauGpHuLjr3I1scDy9q2DvGpziwIOfnu8AqAi3
	yLZwKNyU846o2QfU8lCJWtxegaTtVTVKm1WE3xUkxuYEEcW9V5tuBMXV
X-Gm-Gg: AZFdTZe4xF/BaneiKdivINfuAvYDtiFSoSdehOTzhMuWtfxyt0G8GsbstQmu1d2936k
	TW6h31eTmokXlpLdvnLZh4M1GLgVhCJgMfik5r46BQyOQpQXpCsgS08JAz9FSD3zPX4LmhfxqAG
	ZXkYmRMH11wIgOc+A3X1BUXHZjxfotku6D/ALb8Kc1kOk29KJRCf2i9cIDaHgjNOremmgHAqgT+
	grmpCdsYdM6V7GMvaZ/v6uGTpwnq5E925bOWVDI04JDH/m0PkZ3eCppZtOz9trmnEC+wChGCE5/
	gF5TfrNthDdc7N2i51ZIkZUsWik3ddhjOKS/N8un0sKSuGt8Y/24Y7U3JYNuJNrsfq0Pm2WgXkS
	7tip80D+WW0HmN5IdlQnOTgP9vQkwZSsgBX858Ms1lqosDKCn6gLbMfdKKkvtBDqtOqKj2r1waC
	z8KJabJx9IJBsJfB/V+4xlSx8vY1E5GVKDm1MgBKJGGhUVmHJ2jxeAuWug5qr9lZ/HV7POPUlrv
	2xs3px7Exb9IXHN1uKSiQTSLXR7I4fvcu2uCkwyMQLaxKLg0smENzkk54Zr/lvB9Gdz5+u6kr8K
	VgS/ud+toiF2gNxdM4RHU0DGdoak9ZHjMnVhYQMUDlfQb97KhYqe
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr15040040a91.41.1798392180511;
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Sun, 27 Dec 2026 17:22:51 +0000
Message-ID: <20261227172253.4105668-1-w453y.me@gmail.com>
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

If a peer restarts an association in SHUTDOWN-RECEIVED state, and the
socket has been closed, the association goes back to ESTABLISHED: the
peer is connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

I found it from this message, seen once in a long test sending SCTP
traffic between netns:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

It can be reproduced with clients using a few source ports over a link
with some loss, 6 times in 50 seconds here, or with only one connection
in the new test.

Tested with virtme-ng, KASAN and lockdep enabled: the new test fails
without the first patch, and passes with it. sctp_ifwdtsn.sh,
sctp_vrf.sh and the functional tests of lksctp-tools pass as before.

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |  13 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 177 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh |  71 ++++++++
 5 files changed, 259 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

