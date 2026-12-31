Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704624;
	b=wkGOLT/MgXpL8m/hWqNwie6UhjVOpP9nQweZL7hLsjDO3lyTpGB4pBSkltAj/3DrkKOZ
	 DMPUGmTM01DWh870xNGbQPoSfoCRrp794qIakV0iQGLOC2QuS2guEqqyYtm89we9IpfiH
	 gyjB++Yzs8nz6yCi8mqS5ZrVJMVMz/fFGDPhNPO9yCf8Vfkz9rLV2n0kqLMdXTlD2yood
	 i8zumnhMm1QwQVIi5ZG7QYlpIYjfjK9qeqbMywkD09ydEyti4ZZtKpqsIsEPuwm/m2TM4
	 TUZ/dABqmBjwOtipTQT18RRhrFzh47e4SfEjmZj8/CoAR7MwD2F/mZkQ7pbvxCnRINw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TojsCz1n5QiXYBa/+bn38FRn7M6TIzr8GpgYl9Uxp94=;
	b=xo0rKE4/SsUhfjAh/s55cuqYVDrNCNf20e03Z8wikCuFk3C+Q12YLlZMFbp+E5oTcXtl
	 EdZfdubJVZy8/0kahrlXEooVZuP3pdXJH+wdOp1iFXwfcnBE5caJBycrixLE15MLzZBUC
	 IA+AiJn7Y5TWijK3zKeVkJjJhcfKVokTLdA6vJLDASBlK1dpU4Nc51Ks3mySepskL7m+b
	 thxNH/AEWAg9wVx0Nu5U+sqCL4vliiKlRlabfI6BSP/mVCY8YMIeaNo27QDjZJZNZ9bHC
	 tVrHyDzoF5F/Q+Jo7sTBjzGNlfe8ct+za1lv47+p0Fl1YEqqzkR+y79ScxYpvXst6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH2FVe6o;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5F4606A692
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 08:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5F4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH2FVe6o
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso17393688eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 00:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798704623; x=1799309423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TojsCz1n5QiXYBa/+bn38FRn7M6TIzr8GpgYl9Uxp94=;
        b=HH2FVe6oLFp6mvBSZkxiKWI9tzfg1COHy+2l3aG2emdQi7FP3U5fRtZR10H/+AHY+7
         CiyJlsM/g7f5xeGYJpK2Fmf17UtHKYvyUesaGwOOgJTNg2Eysqu1M/B3BARqaKF0Ub2b
         BT9fuvL2QAkq02OyJ06RfQK7ZspOTrUWSwjL/VG6wrpnWhKes5rSJ6gCNgZpQslmp7Xq
         o5rpcbWA1ZbtToAj97uYovNAYbp4xzDppmgcCVxRCmOpbwpPU3v/T2hoZ7xw/vdVSK7t
         MNVUWobLlmZFe2FqGISj885qhBIzEoG7O5BU5KVYeB6nIJ48aQux7hbf8yQ0sh0Qencb
         cM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704623; x=1799309423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TojsCz1n5QiXYBa/+bn38FRn7M6TIzr8GpgYl9Uxp94=;
        b=Kz+VhtQme8y0P33wTSG7q+MJOajpLd8/uIIUDtGlkoD8RxVDRCEfkxGcx9RqcXdOMV
         kc5aVeIijSpCdanyczbYG36a+5kVQ7CNHjCpVcvwG9VNEV9qMzYd2pZHTdHIiW59zCIx
         V+c4m/FxrslmvffomjgMpizdVx2mfqEL0lxVyOzCT0kaanyEHtf5Ol1Plo0IWIoSXf8R
         +4dmpzZnYtHLAW0TBhFIbYLRKa8aB8MKBR8db8abphNlsOF/eyU87UyjZ+3bgkkh2gE/
         W9289dSkfUI/mStohNYrCGVB0UlMlvZHSCHghmfRbfSYD/BNTMrJO8MXk6ZPEkcvybUC
         6opw==
X-Forwarded-Encrypted: i=1; AL+hErFrf9fdtyH+OvCvtYEC/5JwwMes98y+Dls1LNMjGq8nptgg/GjysWSoHYD37Hs7K08QPamR01YwkvCsYQNirtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz5kZtu57RkgxPXzPCAGcKOYbq3ZjDiuX/KRL0YMCIVWTBVi9w
	T1ZP2BzL40FsCeUnzbsKdyXpSe5+TWMB/Ztgw3RrLFzHiIS9YjDBhwvG
X-Gm-Gg: AZFdTZeoZDREhQnlT5duHwMwhSy+4zRcCEhVNKvz348NFxkxFcjmliZG13JwV2sZGpf
	gUBxCMkG0rTJ4EpTmM9iAKd1c8vTRPEKjHT9skASbs/W7Ig+BVrlD9eyjRZhDK5n8tAZtBwCqFY
	+bA8/xJebbCDSxrOJyDvymlhpDt+M9ojNrMcoQI8R79NVubJL7k9tCbWaxmKZxNEhr9wLLg7xmE
	9oT5nYPDny+9LvBH9n0JFx28sltYZK99XWyCDpfHMS6so8T7vk9VjJFWEwi9zBYOzlgDFd2CetG
	s5l0mrtq7eu7tL55bW7Gi6SFcgyLbH6OuOvSJcsocMszcbZYnrBoFGEN83AGcnuAkMUEyRJIit0
	XHETE24QVWiSb8gekKArGSvw2QO/BNn7Cw/1AR9dX+YFRy6OiRJgqOLsvkfl/RnCrSqt2Tf6MAF
	ncluCmPkaMDFRpky67FzdPNQulSSMgArnynPetAPZdcFqUUwcXg4mym7QKyAFsPLxvUV05GwOdX
	4Ev+Ev75jzefEaD7KzonhIUNO2AfFTc3XAFvwdLD1g+2oWq8vHlH6lbo+gUMavqPkRhhdaBI5XI
	aIQJjSHmGsXki4+5Rku7oCXVbV2wosZXlqA+4iNNaggvl8cWcRn4SWdrofSFn3G4szPJ00CZjt4
	yvoz+KhKGx1EJgVmfTpoJtFcTQPbFD7A=
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr46967948eec.20.1798704622904;
        Thu, 31 Dec 2026 00:10:22 -0800 (PST)
Received: from sohail.tailed9083.ts.net ([2406:7400:125:ed4:e521:96be:848:1c81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59332968eec.9.2026.12.31.00.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:10:22 -0800 (PST)
From: Mohammed Sohail <mohd.sohail.biz@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 1/2] icmpv6: Keep echo replies in the ingress VRF
Date: Thu, 31 Dec 2026 13:39:50 +0530
Message-ID: <20261231080951.172391-2-mohd.sohail.biz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
References: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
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

An IPv6 echo request can arrive through a VRF and reach an address
assigned to lo outside that VRF. As reported in kernel Bugzilla
222148, the reply can then leave through the main routing table.

For an L3 master, icmp6_iif() uses the device from the destination
route. That device can be lo, so the reply loses the ingress VRF.
Use the master ifindex for replies that do not need a scope ID.
Keep the existing interface selection for link-local destinations
and the special handling for ::1.

Reproduce this with a veth pair between two network namespaces.
Put the receiving end in a VRF and the target address on lo. Keep
the local rule ahead of the VRF rule. Route the sender prefix via
a dummy device in the main table and via the veth in the VRF.

On unmodified User-Mode Linux, one ping incremented the dummy
device's Icmp6OutEchoReplies counter and timed out. With the fix,
the counter stayed at zero and the sender received the reply.
The new selftest case passed in isolation. The full networking
selftest suite was not run.

Fixes: 24b711edfc34 ("net/ipv6: Fix linklocal to global address with VRF")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222148
Cc: stable@vger.kernel.org
Signed-off-by: Mohammed Sohail <mohd.sohail.biz@gmail.com>
---
 net/ipv6/icmp.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 7bba9d393295..cc2b816075ec 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -999,9 +999,15 @@ static enum skb_drop_reason icmpv6_echo_reply(struct sk_buff *skb)
 	fl6.daddr = ipv6_hdr(skb)->saddr;
 	if (saddr)
 		fl6.saddr = *saddr;
-	fl6.flowi6_oif = ipv6_addr_loopback(&fl6.daddr) ?
-			 skb->dev->ifindex :
-			 icmp6_iif(skb);
+
+	/* Keep the ingress VRF unless the reply needs a scope ID. */
+	if (ipv6_addr_loopback(&fl6.daddr) ||
+	    (netif_is_l3_master(skb->dev) &&
+	     !__ipv6_addr_needs_scope_id(ipv6_addr_type(&fl6.daddr))))
+		fl6.flowi6_oif = skb->dev->ifindex;
+	else
+		fl6.flowi6_oif = icmp6_iif(skb);
+
 	fl6.fl6_icmp_type = type;
 	fl6.flowi6_mark = mark;
 	fl6.flowi6_uid = sock_net_uid(net, NULL);
