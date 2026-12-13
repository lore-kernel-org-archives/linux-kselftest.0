Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179590;
	b=ccwcA7VesppzDCLIxoZUm5A8Y5sN/YY8uPRsU7GI6Worxv2TIhJZO8+ygUp5kEVNRwkt
	 FC4VhHoI/9uYlw+RoFMtoFASn9wMR+5WOUN+9kY+n1UtXtSbgJgwldO/6IlPKuVWRtnQz
	 WgdSdn/Pnd+Sujz77SWv2NmaVsel14W4/MEsFJBLEDzM+YvsSb4inBE+ucAGFoS9JJXoc
	 C+Tepjxp2w8e1MneroltRHXgS1x5WUSOdGi/zBM5LFqYbuHH3dW5G5cGXljWeZaNtkQ+m
	 RvvKyFN60G55m/S9AfFsG8mbnyxCAy5w3Ah8eJzvYdaYJg71EvmYF4FMZvWfq28/KgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179590;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=+MQ30/lMErlzVKrRnMfjQysF+EKNiOsrlhw3YFQgNnU=;
	b=LR8hPpnqEIcSnyhZKY1bwAVZfBT1jj5vnanQu6mP7PkZ42EvqUjrGKDC8Vvvet7Quve/
	 Kc4iYxjRBi3FWHuMojWlBSK72z5V/uF6u/R0HNitO6oI6aulLcMHBRPFqnM2xuTt8stxf
	 /xf63QKtaTM9RrjNQ6MJug+KOSlT7qs4QBN/Wcy1pXwjAE6S4g4EnsgRvUHX9eIVD5VA+
	 /MLEFlzgnOyChUIrHIhJxgmi7po+snbmgthUQcZMtTZfSPJMomMj1fugFLKFZKIeD9zlo
	 dsQCSNCskX4FMd2khJdCjBzpIs5WX00futNwWVOmrt7nfdQ3AMjSp7YyGGIsn1j4How==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b="fD/tRwZt";
	arc=none smtp.remote-ip=173.37.142.91
Received: from alln-iport-4.cisco.com (alln-iport-4.cisco.com [173.37.142.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06016606A682;
	Sun, 13 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06016606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=fD/tRwZt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1147; q=dns/txt;
  s=iport01; t=1797179590; x=1798389190;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=+MQ30/lMErlzVKrRnMfjQysF+EKNiOsrlhw3YFQgNnU=;
  b=fD/tRwZt3OVE89J2nAA2sso8DS5xhnWAJkTAW5GMn59Zd/Q2mmEjWuPw
   /9ZKaybd4rgcci7JqXQNOPArDJM5lnah2aMTVwvdyKcKqp1OXIxX6nBrA
   MGNCiMl5CwB0TdUOrueOBGWcuRIZe11tW3LaBRF6B0Hi0LzYQm20i16TJ
   Jvu+Wwhe7SFsOmnvmijtzqiLH7su19kf098wlzOgN43hs5tmx+yEtcggW
   Wo84TK4zyOVy+PvpYOlbhLwr1kWqlj+mMrf25E6MQ29jANmcKA1pStGiz
   XHoQMyu48sRp0sgfUwDB8YGTfO3DdK2QAwSzjP4T5oVExCiciaBl5CjLN
   Q==;
X-CSE-ConnectionGUID: 3xBBOMK0TNq1PVfs2IVWOw==
X-CSE-MsgGUID: j4+Op+51SDOrwswksuHlgQ==
X-IPAS-Result: =?us-ascii?q?A0BGAgBHyB5r/5UQJK1aglmCV4FVQ0mEWY9TgiGeLBSBa?=
 =?us-ascii?q?g8BAQEPUQQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBA?=
 =?us-ascii?q?gEHBYEOE4ZckBMCAQMjBFIQJQImAgJGEAYBEoMCgnUDuHN6fzOBAYR+2UuBa?=
 =?us-ascii?q?AELFAGBCi6FdIJuAYFyhAo7hEQnG4FJRIEVg2qEChULg3WCagSDHBKCVpdyC?=
 =?us-ascii?q?T+BAhwDWSwBVRMNCgsHBWNSMwMgCgsSEhgVAhQcARIPBBYyHXAMJxIpFy9YG?=
 =?us-ascii?q?wYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkqCAAIBRkEOB0VTCSVDEkckI?=
 =?us-ascii?q?ggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJjwbB4EMJ?=
 =?us-ascii?q?x0bFw4CKAYVIQuBCxoFB20HFycCGA1IESw3Bg8ZBD0BbgeVSIIucQGBDiZag?=
 =?us-ascii?q?RSXKEmNXWuhEYQtgWmgEjOEBJNmkwmZCCOCNqIHhGuBaDyBWTMaCBsVO4JnU?=
 =?us-ascii?q?xkPji4WHJMBAb8dJzI9AgcCBw4DC5FoEReBWAEB?=
IronPort-Data: A9a23:kJzm86onQiVuNqeK/2PX3/XNoRBeBmKzZBIvgKrLsJaIsI4StFCzt
 garIBnTPPfcamPzet4jaYWwoUNS7J7Xyt81GgturHwxHy0U9+PIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8Ug35pwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0r1nK0tp0
 N9AFBYUNyi9ifns4YyEbfY506zPLOGzVG8eknhkyTecCbMtRorOBvyQo9RZxzw3wMtJGJ4yZ
 eJANmEpN0qGOkMJYwtGYH49tL/Aan3XaDREqUmVpqof6GnIxws327/oWDbQUo3QGp8Kxh/G+
 Aoq+Uz7XlI9LJ/CkAGp1WiznfDMhj7bXI0rQejQGvlCxQf7KnYoIBEfS1a+ifWwlEO7X9VRN
 woS9zZGhbM++mSlSdz8VB21vjiBs3Y0RNtUF+A/4imCza3b5wvfDW8BJhZMZMEjvd07WRQp2
 0WPktevAiZg2JWVTmiY7Z+XoCm0NCxTKnUNDQcHUAEMy9ruuoc+ilTIVNkLOLW1k9T1MTL92
 TaHqG45nbp7pccN27+24hPBji6gq4bhShMz4EPcXgqN9gpzaYikT5al5VjS8bBLK4PxZl2Au
 mUU3suT9uYDCbmTmyGXBuYABrek47CCKjK0qVpuGYQxsje29nqtYY1L/BlgK0pzdMUJYznkZ
 AnUoww5zJleIHenc4dpbI+rTccn167tEZLiTP+8UzZVSpF1cAnC+GRlYlSdmjm31kMtiqo4f
 5ycdK5AEEonNEiu9xLuL8917FPh7ntWKb/7LXwj8yma7A==
IronPort-HdrOrdr: A9a23:wFhvKq3dVaZ+r00hl2zEagqjBEQkLtp133Aq2lEZdPWaSL39qy
 nIppUmPH7P5gr5N0tMpTntAsO9qDbnhPxICOoqUotKIjOHhILAFugLhrcKgQeQeBEWndQw6U
 4PSdkaNPTASXV3ksr+5hC1CJIDzMnvytHQuc7ui1pgUg1ubbht9ENCCgidGlBrXwUuP+teKH
 Pl3LshmxOQPVIKc8+8Gn4JG8LHp9HNidbaRCRuPW9e1OFL5gnYkoIT1HOjr2wjbw8=
X-Talos-CUID: 9a23:xMq0pmG7xz1lOTp+qmI85GQ+PeUGKkH71S7oHUGjU0dXd5qKHAo=
X-Talos-MUID: 9a23:l6UMkQSLF2MdQRXHRXTu2HJFLIQ1up+CL1oSiooFoNSkMSNJbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="927270166"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:43 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id A72FC18000156;
	Sun, 13 Dec 2026 16:32:41 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:23 -0800
Subject: [PATCH net-next v7 01/10] enic: hold the address list lock while
 resetting filter state
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-1-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Stanislav Fomichev <sdf@fomichev.me>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=1156;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=sw2Mkrv2utzQSjmaBNIrYHC92NwSPt7fSxqRF6nxwsA=;
 b=Ly24lNqE54od1624LAAa4WHBOSl+iUCIIQvGH5K/dx5vmYfZn3YecRkx+5GTyn9e3nH2fGaOD
 aNGO2FaczB6AIW0PXFZCgo1qPC4WJjNXeGudGzwV3osBZ/2jn2cW5Yz
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

Resetting the address lists changes the same synchronization state that
the receive-mode callbacks use. Hold the netdev address list lock across
the unsync and the filter count reset so a receive-mode update cannot
observe partially reset driver state.

Codex split this locking change out of the VF mailbox recovery patch.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index dde9098357d1..a35ec6929f45 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -1038,12 +1038,13 @@ void enic_reset_addr_lists(struct enic *enic)
 {
 	struct net_device *netdev = enic->netdev;
 
+	netif_addr_lock_bh(netdev);
 	__dev_uc_unsync(netdev, NULL);
 	__dev_mc_unsync(netdev, NULL);
-
 	enic->mc_count = 0;
 	enic->uc_count = 0;
 	enic->flags = 0;
+	netif_addr_unlock_bh(netdev);
 }
 
 static int enic_set_mac_addr(struct net_device *netdev, char *addr)

-- 
2.43.0

