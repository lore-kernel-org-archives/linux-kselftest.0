Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757955;
	b=YzMGBgrIRNkyVIPBLdgHgPyiltKNS+i2j4lHjvSzoeDXeKitC146vHLXW1acOzzDtal8
	 IBhYyBcT/yGTsu68Fdr3aDG24SvXCaPCU9eAvZbf5qY+N0YqfVRsjxiSrwMALvaKh5P7i
	 137nyUuELGDEw1XXJ5tTjWKqC7HY+XcW26qXdG39kt5NLNI/01EwyozRdS+Xvf9DJxV7P
	 BA3CMnmgMgSn7DURPS8G1caULeJkITt6QSnrUnLkKKlXK9AwKuUCkHOhyu95n5/e/QB2Q
	 /gm3KlR8Kqgo9cyMwX1xNiPrQsfWE2MlaGpPMuP+Jm6caXL7i0E7+FPFyFiGBdi2hCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757955;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
	b=jf6sNj3/GWAmmsbzoTJ0+rA+WIMn4WABo7ZaRe99Rh79ypjRTmfV29oQs/bHpvYCtNkv
	 ifPVW4BEfxMPmtpxcWizE3cKuAitA0zkqsLszL9/9x9CyzYB+HqwTG/rGk5KimBVbZUE1
	 1Ws8eayDIgvC/DgiOtK/KaKW8iLd/pDWo6Cfx2PbT40VkLQ7w7HBOtsl/EVpzQUBLQ9nb
	 RL6avdkLtjpFRt/FCMunPtHyy6ZuUBtVv0Dmjce9wkcwsdEkdgFcEikIPhF55q4arukpY
	 avZhky85x5DNSr1vshQ3M2nMGI6ntpgaMqGAXysKTIjjD6+aYyA9cwmZuWV4jvsAwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bK6QBHRE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="kntE/fwF";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2103606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2103606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bK6QBHRE;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kntE/fwF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797757953;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
	b=bK6QBHRENVF60V0ZPFPezOH5FUVBWeHXx1a/m0VZE2D1N8QkBoL+TbZ4p/s74Aq0ZJugdz
	ErX8kRF49EEjsWMIMJF+iHPihy6QjlIS+nuiUiseyNOBB0RAcJurebDoKY0e/I82UQFPrw
	y4h2S66YYCjRtI/TAM24xPJE3Kz4hLU=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-360-SWTgW1h_Nh-MMrX4ViTb0A-1; Sun, 20 Dec 2026 09:12:31 +0000
X-MC-Unique: SWTgW1h_Nh-MMrX4ViTb0A-1
X-Mimecast-MFC-AGG-ID: SWTgW1h_Nh-MMrX4ViTb0A_1797757950
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bdbc44a234so1950245e9.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 01:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797757950; x=1798362750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
        b=kntE/fwFZ0dcu2iUcaY6jOfRqi3EhhkFJmClOEuS5zs917s8yX4ew2JZviQAU2p3LT
         ltklCnrm8XnIr83DJQwN/ynK2D9jUGhdyUGXMXTd37+WK3lm/IBSxqg9EnuumVYaWpa/
         5Ow0Jue9owIcMPPEmab3QMHmuaR6WHYaO0LlAVMnA+XFnZjhC+Nmt6WtQGtqgfgpNfEb
         B1SUdv/1uTTdbn+DtORe6VHeYW1gQ7EYKZEP6dnVw+6yyZNkBy2I9goSCdb2SLPO9W9U
         36eaBUGlN3pP7Zryo/lHo7cqJNW8uZbMQi/kiWvQ+jS8/CZusKOxcCx8qiRllFfr8ewb
         gmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757950; x=1798362750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gm59il0cTont3TIVYbuYl5yZmOcTdflQ4yBKgNev7CA=;
        b=u4qdTxZI0wx5mGDfxcw8FlxVfmQ3lpzdtqN3YGTnoTR8tkOcWl7/UEplsLgqpxW9ea
         ASS8kKscWjDfMumRryHMdx3dptRvQZaHxG7xCgpR3R4s82LD/Ltls80IijiK2tMwSD9r
         enBPkUTDirGZ2JG0uzuo+2LZGfJeJioIm9t9wTIQnJsguaCFqlNo2B9n++1WT9BkS4Hn
         BFUShrDBrBTMDyPcUCI+9xTQQUcTyTmAJbII+37/jg0k+Xi4MVtWj+NjodgAhxiBrtbB
         /NJU5mATvsVNZub3GO8b//07HefPANr/EY8XFwSddC6wGRgnvm+6PoC8bRZOEWg4MZkM
         LchQ==
X-Forwarded-Encrypted: i=1; AL+hErFpDlgeHnERrynGstLgsRC9AkQE2yf3keq0glDHpa60cckLf/65hS84cubhcMUlA4nJ3xUkpjPCluCEdIJIMkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uERkoruAIqHtjvwlWoV4WF7JfJtCso3KT1gVE1C2rkkTmODtbcv
	4hCJrie6IHK67jIMxxniEm2BwWpYp3u9vpfPoJJNcd7MplciFqj1CLJLeKaX8hV90oZhqHPiQNh
	o5+77qRLSy1QEQgtMCvrfMWfqTXR3BUW1Mw1Coz3yJk1epXU4Pq5eULTOH9FSysd30tracQ==
X-Gm-Gg: AZFdTZc7goabrAsZ8QuikPeAWss/uTKfbzw2OAJ6t76EloyTEFuSluHQQESuvt97V+U
	FgXwObmlrv/9yky5jOZUZlFUi6EpjImqEYQclcDiyIuRihexs7lH1wvRKXISiFH/Qwtgz15DKzj
	EyrHM55grSwcoOKrxYtdBrv3xdgRWxzFiwCBhfLuxGYwIZVlY8A1Uw7WTOjyDdgdzwXAQFU+VqB
	K2ticUKYnc/r86sldVLzEHvwbTp0xaHARoLFzfUCa42+TZoCHP3Vg7dd+7s5ZpZ9CkqLKdvCLWe
	DBx/Fox+9geBiAJKdTNMXt1lAXD++nLHHVTmaKcihT8oaCLjmAOsFaAhwxFEngGa3/pfGVA/W7C
	8YXLxWdmrooeU9A24Ww+IVqW7Wwp2jdn3sjIw1R/8NGhAcKEdLgch//wvQCBqv1jb+vC43ehTYE
	U7slPtsRKmQDzs7UoEqxN4acglZtv1y/UBpC9jY6m9Yh1fnKVR6jXk36U=
X-Received: by 2002:a05:600c:46ce:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdb273405bmr66080205e9.3.1797757950288;
        Sun, 20 Dec 2026 01:12:30 -0800 (PST)
X-Received: by 2002:a05:600c:46ce:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdb273405bmr66079675e9.3.1797757949872;
        Sun, 20 Dec 2026 01:12:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm126497085e9.11.2026.12.20.01.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:12:28 -0800 (PST)
Message-ID: <d34ada91-f96b-47e5-9513-d92933b41d18@redhat.com>
Date: Sun, 20 Dec 2026 10:12:27 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/5] net: add dev_scrub_upper_xnet() helper
To: Zhenchen Wang <zhenchenwang@foxmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 andrew+netdev@lunn.ch, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
 <tencent_C40532DD94BF73342ED820879C326A26A606@qq.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <tencent_C40532DD94BF73342ED820879C326A26A606@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:11, Zhenchen Wang wrote:
> A tool-assisted review found that VLAN, macvlan and ipvlan pass an
> skb to an upper device in another network namespace without scrubbing
> it; in UML, an nftables rule in the receiving namespace matched a
> mark set by tc on the lower device.
> 
> Add dev_scrub_upper_xnet() to scrub the skb before skb->dev changes
> to the upper device. When the namespaces differ, it calls
> skb_scrub_packet(skb, true) and clears skb->priority, matching
> ____dev_forward_skb().
> 
> The receive path can resume at another_round in
> __netif_receive_skb_core() after the software timestamp check, so
> the helper keeps skb->tstamp. It also keeps skb->pkt_type for the
> VLAN PACKET_OTHERHOST check.
> 
> Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>
> 
> ---
>   include/linux/netdevice.h | 26 ++++++++++++++++++++++++++
>   1 file changed, 26 insertions(+)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index d2d1371abe31..40b4b0427bd5 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -4545,6 +4545,32 @@ static __always_inline int ____dev_forward_skb(struct net_device *dev,
>   	return 0;
>   }
>   
> +/**
> + * dev_scrub_upper_xnet - scrub an skb before delivery to an upper device
> + * @upper: destination device
> + * @skb: packet received on the lower device
> + *
> + * Call before changing skb->dev to @upper. If the devices are in
> + * different network namespaces, scrub the skb and clear its priority.
> + * Preserve the packet type and software receive timestamp.
> + */
> +static inline void dev_scrub_upper_xnet(const struct net_device *upper,
> +					struct sk_buff *skb)
> +{
> +	ktime_t tstamp;
> +	u8 pkt_type;
> +
> +	if (net_eq(dev_net(upper), dev_net(skb->dev)))
> +		return;
> +
> +	pkt_type = skb->pkt_type;
> +	tstamp = skb->tstamp;
> +	skb_scrub_packet(skb, true);
> +	skb->pkt_type = pkt_type;
> +	skb->tstamp = tstamp;
> +	skb->priority = 0;

This can potentially causes regressions to existing setup; I clear
justification (relevant use-case) would help.

AFAICS every caller sets skb->dev to upper, such assignement should
be moved here.

I'm not good at picking names, but this is rx path only so possibly
some variation of __skb_tunnel_rx() would be a better name.

/P
