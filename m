Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888628;
	b=OBcCIyL1v7Xi1FkVqGQNszaxnwU9c+sGKIjdtkQwEtG+SxR9sLmYJ7kmPQTj0fCnaAry
	 y6W+zCm4XDCTbJtsAE3JTI7o5iDcqRkE5IGvX446DtFaI+j7oLDwBI6CWcr5c/EmH2nkE
	 ggTWOBCnwm8nK/qlyQP2WPBLuqtkcUycpAoD+I9ORFRrNGqFHNKSxf+z+Z8RuVc6IUK+K
	 2mS2ee9Ndh33IKztsJmgQtW12FlpChvSKaOIl7YR1vRQbZXYlQUqJpeMM/sWM88iN/c4Z
	 1UAd3220dWC1zGmBsz0WpxI7KL7u/jWv5U7q1Jj2do59okE+9kMKYg9GVv8l8qBYgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888628;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3Wkv/uTkffViWaH9SeP4Yk8ViCSBHNg2VHrqZxcsbM=;
	b=DdDeSNs2O3EBwYmjnplYfybkvE8ByUq6aaEhrvmxxGRmIehrQG6spCNLoH8rjEJo/maq
	 aJmnntq2ANe199HM2oLqX5Y7FG1SYgb6BA+3DUvjyCtjZDNJ7VO7LoSG6t5ztUQk7OMR2
	 Awx7cuJn8Rx/Toc2AnDAkxec2XY9TZPW2+7d+ZhBDGuGFZDJOYWDQ6ILH/iWRKkEFfP7+
	 su95Uu0k5iOqszy+WYBVgk3mLIdZRzYPRJn6AnU9kNcWxrOSfDpD49VwiTxF7hml0Yz5V
	 76oktH+HeAeMijag7FkIxy/QhKXiK1a8Wb7QPu1+QIl+ih+jYSjKWkoIqFOgOl4PcHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=q1hqOs1A;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45418606A32E;
	Thu, 10 Dec 2026 07:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45418606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=q1hqOs1A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=q1hqOs1AK/hrR+4FjW/tu4b+ZTlME/7Lul5poNYmPxrgs8naRcFcFVTqetQaGICQR1rbHcrm9r/Nn
	 AQldNEV1A8RANh6byE7pmCSo/iAJwmTkHz/KYw8qcEH/buTcaxZUjTjAJwBBT/54xO0R2x5Put1p/9
	 8/9OK/e0sXh5vaOY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1a582869b-15a38;
	Thu, 10 Dec 2026 15:43:38 +0800 (CST)
X-RM-TRANSID:2ee26b1a582869b-15a38
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1a5805f7f-7a41c;
	Thu, 10 Dec 2026 15:43:38 +0800 (CST)
X-RM-TRANSID:2ee96b1a5805f7f-7a41c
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
Subject: [PATCH net-next 2/2] selftests: net: big_tcp_tunnels: run sit with checksum offload off
Date: Wed,  9 Dec 2026 23:43:00 -0800
Message-ID: <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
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

sit was skipped with checksum offload off because it did not use
gro_cells on receive, so no packet larger than the MTU was seen there.
Now that it does, run it like the other tunnels.

Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 tools/testing/selftests/net/big_tcp_tunnels.sh | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/tools/testing/selftests/net/big_tcp_tunnels.sh b/tools/testing/selftests/net/big_tcp_tunnels.sh
index 1e8387fce993..d5347c95de19 100755
--- a/tools/testing/selftests/net/big_tcp_tunnels.sh
+++ b/tools/testing/selftests/net/big_tcp_tunnels.sh
@@ -341,11 +341,6 @@ run_ip_tunnel() {
 	local csum_offload
 
 	for csum_offload in on off; do
-		# sit does not use gro_cells on receive, so with software GSO
-		# on the sender there is nothing big to receive.
-		if [ "$1" = sit ] && [ "$csum_offload" = off ]; then
-			continue
-		fi
 		setup_tunnel "$1" "$2" "$csum_offload" "$3" "$4" || exit "$?"
 		do_test "$2" "$3" "$csum_offload" || exit "$?"
 		cleanup_tunnel "$2" "$4"
-- 
2.43.0



