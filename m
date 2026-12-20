Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779380;
	b=g5lOMpgKA88vO1E4IBIfJyCJb0BXfRZo/qhixyxIz3aLDyVApENtVXzKTcdvIVitknzi
	 H5yyFWjPLWiKUsnbbyynLhPCnFEsEN+oQ6bRY2RzuodCxO7h2JlmEGhtMc2CuQyHqDkwC
	 pAdqPCjLF4UFo/qLzM/HF8qe1lwj2evqYH44HFWAgK1R5lClEs040LsjEr1hWtLSa67ak
	 lC2wcx4wDGlYbkWiOs7JsBPm2uZRCkMZ3Z3+9TLy3IQP5nMPUj1I38yex1R9ToSfrPd/y
	 uhciOBUq3iaJF1BEQeA6r7KVz/VjTDyFCSdJxTNyIJpeLsNhNMgaaTQRT9p5W1BIMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779380;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q9iCQQsZxuvhci+vYXepF4HwVlVzbL/ElepjgOHWnoA=;
	b=Njif8XLgCS79Trdr9wQSFN7QpnhXPmp2kfZUiPehK3yWbzWwet7fB8moQgGqe20eLZw3
	 uEI4dqtF901OSmB32kJrK+E94qVrBRTgRSgo+5aObj9GhRd+6ud3I+roYzPrJpGm/V/R5
	 7XeAwu9CAt6GwLeDEUDaaSGRPIe22R9e6ITyHlrC9MJMVgBt+V+uXXlaqJPhbxNHC4wCl
	 HJOMCniI2PjRIfG2lTEQBBFvKI7tYFPlAunhC27xo83SZwbXMS0cePraze824PdbMIpf+
	 V4uEx9dFeJGilK7+LN2Cfr29hedtpcbfIfjjr/DA0snqvVKQ+hnvBrVFZ48QT9HBTXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLk+CrTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09BB606A31A;
	Sun, 20 Dec 2026 15:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLk+CrTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13101F000D9;
	Sun, 20 Dec 2026 15:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779380;
	bh=Q9iCQQsZxuvhci+vYXepF4HwVlVzbL/ElepjgOHWnoA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mLk+CrTIqrtg6Fi2qb31opXWIxFGl91pEioPvq9rBJqzl+kUNCWuppeANBt1iWbim
	 UEEFz6bFd08cuHwZETrzhmibd2G2Sph2DJOzmdT1Oc6T+K+QfoRU2j9/JFaPXnrnG9
	 qoxSlGzwMUYZ7dLISpJCdOXK3+rdewlxs8btaBNT9yPdEQSF9mH1lhDSfOMaxbSYr3
	 tDLVIs2eRAS9thKYUHGHPFk9GwbeeLIQ/5yg3fcIco112bnQkTINTeJ+fAef+2MnTb
	 dMIxGF3hCyXXJUjHepu+eVMlzup7rOkgWHUYcTaUspALKPm1Dig8vtUP7ch7T8WVOe
	 bEa1UsKoWTkZg==
Date: Sun, 20 Dec 2026 07:09:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Star Chang <starchang@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, Donald Hunter
 <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 0/2] arp: Do not learn neighbours from ARP
 in L2 multicast/broadcast frames
Message-ID: <20261220070939.7fd9ab0c@kernel.org>
In-Reply-To: <20261217063105.1117356-1-starchang@google.com>
References: <20261217063105.1117356-1-starchang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 06:31:03 +0000 Star Chang wrote:
> drop_unicast_in_l2_multicast does not cover ARP, so on Wi-Fi any station
> that knows the group key can poison the ARP cache of other stations with
> group-addressed ARP ("Hole-196"). v7 extended drop_unicast_in_l2_multicast
> to ARP; Willem and Paolo pointed out that this changes the semantics of
> an existing knob.

No acks from L3 maintainers arrived in time for net-next PR,
let's revisit this after net-next reopens for v7.6.
-- 
pw-bot: defer
