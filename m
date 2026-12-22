Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950974;
	b=WfSgmhQPakVCKPUNENXu4iMqzlr5PYlpxF6nsery3biMDqd28F1aa/niQuVbBQz104kj
	 tqMBlydwKiNaMRDLyBWpnj4+KN4HxKwrrYbX/9LuWgbRVgvb/lQVv4qpRxZM1qUHLbzWZ
	 jHCwwcKoremr0isJiv2JGcSkYe6SBmQKwEXUQw8SsSEikdjb2gOsDJ/JyJwZipqnkAWWp
	 UtDmh63eV8AIQZcSs9egKYvq2gda4ICKD5gOlmB2aimLz3iWfzm2Od2GakUK48D9MV7FA
	 5IPZ5BK0oHQTVnrxS9pgE9gN8U+fDRWIiFOf0/rP7eUYooJ//Fj7W+G/h+J8Me3erMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950974;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
	b=izTMuUJV2sM+JcpyXiwY54CqtfvKy4fKFlrWgrgFMJBb0eEnz9smdpJ/0R9rJYQSyPAM
	 qf/VlZgnXBVLMHUebUnODk/WVux9e/yxMvVFk66CIlRE/S6yajSReoRcbtutyMTYn1n/h
	 VNdmxsslJ7G2zYgOnLHzuke+M79ArMQ4SVt2w+gUy/fl9W/0EoUFxqIEHlo9Ls+0bAp6S
	 hHcXuHf57AaHxy/8mJ1RIExPlWrj7GkMBrQvQNXSFZXTyDNQyCF0VxSeJmx5pq6cp7Khm
	 93BxctOcIQK5wwOrTfEEQ3+3mXek3aJ4zwKHV6IryRRr6rESjxDD5o37oy7msT9BhQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uk6Mt5+v;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=svBAuyRO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1D0606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uk6Mt5+v;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=svBAuyRO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797950973;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
	b=Uk6Mt5+v9hgwG1+1aHToh/zYI+tR3TBFc90ze5GTmI51F57S3KfeTekDwqDOgR6F05CzO7
	CKDNq9OCEl0aQY5wWRzcVzkRwLkx761xBhJI6f5eSk5+lxxZC5KAFPLNKbx4+/uDWJLQ5R
	19dgEL0uxC/EY3PjTe6z5K1Tjx+Htvg=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-246-9uJSpTvzOwiH7ZDHTui2_w-1; Tue, 22 Dec 2026 14:49:30 +0000
X-MC-Unique: 9uJSpTvzOwiH7ZDHTui2_w-1
X-Mimecast-MFC-AGG-ID: 9uJSpTvzOwiH7ZDHTui2_w_1797950969
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4aae099f5baso585532f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797950969; x=1798555769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
        b=svBAuyROtLyGDGi47SDlGbYvEoLK+m5L+nCTo6PzEwoeB5O59MWcwVGxEl3vCYOdLn
         7EvlbHuOdt1vD6goCYGXsgcXZyelcqblNji3snxnLFX9vFbBMb+b3O3LrrVGTqr1vot6
         52tVIZv5wTH7crd6S5raCTiJGYC2MZpW01Td9LOZpPUFPRmOIWmVnJcVMPSIzMH17WX+
         AK41HwTy2KAabyjGzzKkAgn4UAqAPM3VEiPRWjz7grJ24C7SmGpyyQhykZ82WqTu4+Fu
         7yBRW6LJcx5d1Ejffq1Y/Vbhf85hVbW90o+L9ONBHqSVbX2zmd8LlRva0+ZTNVM2888W
         3rDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950969; x=1798555769;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
        b=NaiWRcUwYQHkl43fHodAG4MoDEv4k+bU2iHGFlYbsiC4zONkxBskYLVJ2G8WPmwLfI
         GX7rgafrMguK7vFWP647uqGyNPYaWrzoMcHW028K7Et9rCian8sYAgogBEQtC8mA+TfA
         Fwz7aXUvCSlIE74cbV5d8+wH8SkLq41Iwhhiul5bsPtc/ouBPpVhBCa2RGYf/1qnMaYm
         FAY7+7YpiQHXN4R1Wjkd6bvQ7vZ1Be76b4uH/QQQnnsL5DhpHtq45XKXNgrVgb+887Z3
         OSrI0ux0dh3hph2dUoRPzHP3TXqAsgkK8g04K57gtl7Oc9HFl54+Qbs2ubeaNNUhpzp3
         0ShQ==
X-Forwarded-Encrypted: i=1; AL+hErFmaH+r9gT2XwbfUCYFNwYSefzGW7vqmL//OUrEuOHKDwXXdsv8Ot+ECuahUeomYrFp6rpwYgJGDbmRxCNEYT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEGQAVRKrTdIO4AcVJgEQEyy2e07a1Ndlw32nUe5Vym2iZcSWL
	ktH74TU01i/t8Z7AoRCjAkHZkQ0Cir3OWQDFYi65mm0gaD2U4FjM/ydLIlX11z90VxpQ5huqXKx
	CTTIGhigSGYfDi6xqboROnjkBgqECYQN5nGbMr2IL+6L+zDCFPs3n9f8/MxFGjAy6YGvntA==
X-Gm-Gg: AZFdTZcbp2D7vC4wZ+q/+pTM7SrVmMjOig2IAm4ZXmLWU3SHHu8OQwX5ytr5opn3C+U
	RIhxrArWuqGt00d6gehaYuLE+MPLRV28/t86LdWKRJV0dXRBPNwb2OfvSERjjNRLlgKVU1mp/nM
	es9yuqrYx9F234784sQYlzjUGgbc7nr+PG7IS35+Nj+DQAvNYdlYPzUqOgCL84/e4qPG5lauUko
	9GHPOlLYGNJRKVa37t+fw6vBvEJEEh4MSY+iKPsuw4KVbLDe7hsE31ZTNe3vtIS5qUznzF7XJc8
	LcCWDJ3U1XKVGPzXJoxpwm706l1f1gn3Iz0l+cE0RWcQwPiVfR6eaPpAZemunBxuZSd48AfZKi9
	TzTg/uFQTKGqyHYmsF4pFX7Jhklhe3o6kUkoJTnCVmnAjupJ3H4mRzaX+371GPA5tnNhjnBnTqT
	DjNXCLlJYUgc+bJIvSUd4mxoeRduMy7M07nHPQ8OE3WTzit3BjWc8dG0o=
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id ffacd0b85a97d-4effbcc81abmr3883695f8f.26.1797950969329;
        Tue, 22 Dec 2026 06:49:29 -0800 (PST)
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id ffacd0b85a97d-4effbcc81abmr3883650f8f.26.1797950968806;
        Tue, 22 Dec 2026 06:49:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm24897172f8f.23.2026.12.22.06.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:49:28 -0800 (PST)
Message-ID: <34e774c2-9807-4922-a569-286858575413@redhat.com>
Date: Tue, 22 Dec 2026 15:49:27 +0100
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
Subject: Re: [PATCH net v2 2/3] vlan: fix MTU propagation over macsec
To: xiaolinkui@126.com, sd@queasysnail.net
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, shuah@kernel.org, netdev@vger.kernel.org,
 horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn,
 netdev-bot+sashiko@kernel.org
References: <20261214100406.2291385-3-xiaolinkui@126.com>
 <179752346228.3147.2240246137327129296@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179752346228.3147.2240246137327129296@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 17:04, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new guard in vlan_dev_work()
>    (net/8021q/vlan_dev.c:1099-1101), `if (vlandev->mtu > max_mtu &&…
> - [Low] The updated VLAN_WORK_MTU comment in net/8021q/vlan.h:139 reads
>    "clamp mtu to vlan_max_mtu(real_dev)".
> 
> --
> 
> vlan: fix MTU propagation over macsec
> 
> This patch makes vlan_device_event() (NETDEV_CHANGEMTU) and vlan_dev_work()
> (VLAN_WORK_MTU) use vlan_max_mtu(). As a result, a VLAN over macsec is
> clamped to real_dev->mtu - VLAN_HLEN when the lower device shrinks. The
> clamp is skipped when the lower device is macsec and the saturated limit
> is 0.
> 
>> diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
>> index c23704e2a04b9..a8eae98e11078 100644
>> --- a/net/8021q/vlan.h
>> +++ b/net/8021q/vlan.h
>> @@ -136,7 +136,7 @@ void vlan_filter_drop_vids(struct vlan_info *vlan_info, __be16 proto);
>>   /* netdev_work events propagated from the real device, see vlan_dev_work(). */
>>   enum {
>>   	VLAN_WORK_LINK_STATE	= BIT(0), /* sync up/down with real_dev */
>> -	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to real_dev's */
>> +	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to vlan_max_mtu(real_dev) */
> 
> [Severity: Low]
> This isn't a bug, but the commit message says the comment was updated "to
> match the new behavior". The new comment describes a clamp that always
> happens.
> 
> vlan_dev_work() skips the clamp when vlan_max_mtu(real_dev) is 0 and
> real_dev is a netif_reduces_vlan_mtu() device:
> 
>      (max_mtu || !netif_reduces_vlan_mtu(real_dev))
> 
> Should the comment mention that exception?
> 
>>   	VLAN_WORK_FEATURES	= BIT(2), /* re-inherit real_dev features */
>>   };
>>   
>> diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
>> index c51a6b9b12560..369aa3cf84e69 100644
>> --- a/net/8021q/vlan_dev.c
>> +++ b/net/8021q/vlan_dev.c
>> @@ -1093,8 +1093,13 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
>>   		}
>>   	}
>>   
>> -	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
>> -		netif_set_mtu(vlandev, real_dev->mtu);
>> +	if (events & VLAN_WORK_MTU) {
>> +		unsigned int max_mtu = vlan_max_mtu(real_dev);
>> +
>> +		if (vlandev->mtu > max_mtu &&
>> +		    (max_mtu || !netif_reduces_vlan_mtu(real_dev)))
>> +			netif_set_mtu(vlandev, max_mtu);
> 
> [Severity: Medium]
> Does this still leave the state the commit message says it fixes, "the
> VLAN device keeps an MTU that the lower device can no longer carry", when
> the macsec lower device is set to an MTU between 0 and VLAN_HLEN?
> 
> macsec_setup() sets min_mtu = 0, so something like
> "ip link set macsec0 mtu 2" is accepted. vlan_max_mtu() then saturates to
> 0 and netif_reduces_vlan_mtu() returns true. netif_set_mtu() is skipped,
> so a VLAN at 1464 stays at 1464.
> 
> The commit message says there is "no meaningful clamp target" in this
> case. But 0 looks like a valid target. vlan_setup() sets min_mtu = 0, and
> vlan_dev_change_mtu() accepts new_mtu == 0 when vlan_max_mtu() is 0:
> 
> net/8021q/vlan_dev.c:vlan_dev_change_mtu() {
>      ...
> 	if (vlan_max_mtu(real_dev) < new_mtu)
> 		return -ERANGE;
>      ...
> }
> 
> vlan_newlink() already uses 0 for a VLAN created over the same macsec
> device:
> 
> net/8021q/vlan_netlink.c:vlan_newlink() {
>      ...
> 	max_mtu = vlan_max_mtu(real_dev);
> 	if (!tb[IFLA_MTU])
> 		dev->mtu = max_mtu;
>      ...
> }
> 
> The mtu_limit_no_wrap selftest that goes with "vlan: saturate VLAN_HLEN
> subtraction in the MTU limit" expects that.
> 
> So a VLAN created over macsec at MTU 2 gets MTU 0. An existing VLAN whose
> macsec lower device shrinks to MTU 2 keeps 1464, and
> vlan_dev_change_mtu() would reject that value with -ERANGE. Is this
> difference intended?
> 
> Does this also change behavior when the macsec MTU is exactly 0? Before
> this patch, vlan_dev_work() called netif_set_mtu(vlandev, 0) and
> vlan_dev_change_mtu() accepted it, so the VLAN went to 0. With this patch
> the VLAN keeps its old MTU.
> 
> The VLAN MTU never drops below the IPv4/IPv6 minimum, so the IP
> configuration on the VLAN is not torn down. Routes keep pointing at a link
> that silently drops full-size frames.
> 
> vlan_device_event() also has no matching exemption. Every
> NETDEV_CHANGEMTU on the macsec device still schedules VLAN_WORK_MTU, and
> vlan_dev_work() then does nothing with it.
> 
> The later patch "selftests: net: add VLAN over macsec MTU test" does not
> change this. Its mtu_shrink_below_vlan_hlen case asserts that the VLAN MTU
> stays unchanged.
> 
> Would it be simpler to drop the max_mtu/netif_reduces_vlan_mtu() guard and
> always clamp to vlan_max_mtu(real_dev)?
I think the above suggestion makes sense, even just to simplify the code.

Also I'm wondering if it would be simpler/cleaner just raise macvlan min_mtu?!?

/P

