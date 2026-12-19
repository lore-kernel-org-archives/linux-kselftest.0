Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654651;
	b=wwwuDWyLJi9m6+Vz4le9NrG1zwfyINIGxXYzTC7x8+4DB6R7XMEjDVEwYU0oXt191EL+
	 4kMGjjM6R+1MEH3pbzr/UdfTtvDVpyqJGbLEQVR3wigCVkmsUamD16Ih+foKSj4CJDvbm
	 LUoutXQN/zSIQoWevElxnt9G6UxOuSkU997j/EsZhIv4biq/vrq5caWau01hfT4WcDaER
	 0LrtT9sHDUDWq4Fvz6/EGkoqXbVz0LopTPlb9pnvZrIYsFk/6mKeiG8xOXnX5f5xa8UIl
	 qLJa/HVUhsjHB6FBoXnxAypHtU0X72G80rMTAQ8/5EBrS6WhLXue7qQ4sO8cT1OFXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654651;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FCvn0NrVxzdylTk4ODhCylvTsneaWzF7QbB8aQ0c9ZM=;
	b=zw6bXUEpzX212v2+6hW5UNN52TI9GoFgVy/H6ILlmKMKkMjZTLSlXcPpPic5+THUrd0b
	 /gRnsjsPSyxKT3PxtbaQpi3EQzEyBkfHwf/pH1K0ai6i0aDhujvnUIhae8fUulh27mq2T
	 UHzoErcxHa1lUMFFB/HHdUNz8UUkVhq3+kJd9hWQriGOpHuL/lUAZ2NEn//zVika6GR9E
	 Dxn+Tt0fEzEBzTWqlVGp6h4xZWDaW/u1aEkYRXJkpt9byG8lfS9o+TCxAgQJUnft1hkli
	 lBpE/amtGfUYWZoUtsNDKjZxcnHKV+rv6x0pMmF+Wao5DlzkUxHhDrKXzRwBGaMd04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiV6Xc22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E33B606A691;
	Sat, 19 Dec 2026 04:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiV6Xc22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AAA1F000DC;
	Sat, 19 Dec 2026 04:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654650;
	bh=FCvn0NrVxzdylTk4ODhCylvTsneaWzF7QbB8aQ0c9ZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CiV6Xc22cNt2cmirKAo8xTfvZ+4HWpj/S+mMSx3LeCdfco9Q87jT4x6xsH2SrMT7/
	 6ZepVInCEg6C9VpppyqTYoGCzi5WEe9GaRmZYdqJCOWAlWNKQM7OP5IZoEhDT4gl94
	 Sqy5yPuTJQ1Be7Rb3j++UyIJO6AJOMzbW/slhp/37Sc1VuFvMu0udhrSVzYlWd2rMk
	 V0DQilTABfQgeIBL9uAl7uKojCLYZ6gcDgsK6UDpEnY3yYj9qbDZtboCQymg6hEmiF
	 XblDCBWRJ3zzm2zx1clS2ptwHcS1Vpk3xOuJdlaO5wzXOAp6xX3dLEeuDuMfK0ypeL
	 35SD9RpzBnTow==
Subject: Re: [PATCH net-next v7 06/12] amt: size the encapsulation headroom by
 the outer IP version
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:49 +0000
Message-ID: <179765464952.3147.18005481906712870401@kernel.org>
In-Reply-To: <20261214233455.666983-7-omar@blockcast.net>
References: <20261214233455.666983-7-omar@blockcast.net>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] amt: duplicate headroom and MTU setup across mode branches in
  amt_newlink()

--

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c
> @@ -3993,10 +4000,10 @@ static int amt_newlink(struct net_device *dev,
>  		amt->qrv = READ_ONCE(amt->net->ipv4.sysctl_igmp_qrv);
>  		amt->qri = 10;
>  		dev->needed_headroom = amt->stream_dev->needed_headroom +
> -				       AMT_RELAY_HLEN;
> -		dev->mtu = amt->stream_dev->mtu - AMT_RELAY_HLEN;
> +				       amt_hlen(amt);
> +		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
>  		dev->max_mtu = dev->mtu;
> -		dev->min_mtu = ETH_MIN_MTU + AMT_RELAY_HLEN;
> +		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
>  	} else {
>  		if (!data[IFLA_AMT_DISCOVERY_IP]) {
>  			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],

[Severity: Low]
amt_hlen() now switches on amt->mode itself, so two blocks in
amt_newlink() have become identical: the needed_headroom, mtu,
max_mtu and min_mtu assignments in the AMT_MODE_RELAY branch, and the
same four at the end of the gateway branch.

Neither branch changes amt->mode, amt->local_ipv6 or amt->stream_dev
before those lines. Nothing reads the dev fields until the if/else
has finished. The gateway paths that jump to err earlier don't care
about dev->mtu either.

So the four assignments could be done once after the if/else, with
amt_hlen() stored in a local hlen instead of being called three times
per branch.

This is not a functional problem, just one less place to keep in sync
when the v6 bits land. Could you fold that into this patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
