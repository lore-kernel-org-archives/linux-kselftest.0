Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948931;
	b=lvoMVsDPPb9RyFBFqGPSR1aQoxIKd+ja5PMenaQzpm3UQbt+GNQQH91vkbljbxrc8XnZ
	 B1u4LKrcMkieG8kt381GLJQ1beJ5vCPpiMhWylX/ObDfvX9JK0HWEwhmy0R4T4Ta9KSwz
	 gBClfI2hEy/buPtKSL5218lR5TI4aUGpd5t50ZGMq28tMgq4PKvvyY2BKujSYibeuhK/Y
	 oATm4yZUv6K1TFKbUq03m4Sd6CVIfKkuxwZ6GSz95zI8DxWeeTLRdUW+MlttzGf94M+pA
	 VyY9TuwVEqnn3UssCwHf0FBIOP/RCJPBfTW0zYftv02dBtqLB5mR7zdEZa8BDD0wZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948931;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
	b=A5SZXfYypowXHd47Ow9JMBq9zQ3BCpeUU9FYptFTEH/TWrEXP5+MBLGyno/W8P/w5OuC
	 eZy1CA+rO+5TY3lp5mlhX69A+X+R7rBbPYm228FIrNFl1iKnZc+VPuiII2PneAvVPy9QC
	 kCEkqIBL1f9QrIb+Yq86xpG5XvnRKkeNluS92PhLl+6M4/X63ecuWS88IT0BO5BPRt8FS
	 vUxtEIIs2kZCEIekVfaDNO2PIBwOBr97CT6tcS91FidJfudPHbkw0Cy64FtB1iSsEggkW
	 BdHSFhCyYlRRiGZyKGahiqa7pxNFLnktFYBBHq+VT9k0XeqJAXeP5NsWvqgp/rn4r0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bTtyDEuf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aqvjl6y2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A144606A336
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A144606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bTtyDEuf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aqvjl6y2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797948929;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
	b=bTtyDEufyVa3qPzRPKoR2Z/tG7/pITjlJ3HvUMkckmFYvFBrOivVFglcDWCsl1WsVPfLhx
	SnYaEDlh6v0Z2dZ3sHfSqGj8vc6VHcwytxNIfPcURdbxu6mUQElKh8a7k3WYXjzVIjnSfC
	eq+Jnws5trMx0VqyHIFSF/bAZqNbdvY=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-336-Z2NyvffqPsy8TASq2Zsq4w-1; Tue, 22 Dec 2026 14:15:27 +0000
X-MC-Unique: Z2NyvffqPsy8TASq2Zsq4w-1
X-Mimecast-MFC-AGG-ID: Z2NyvffqPsy8TASq2Zsq4w_1797948926
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso6413375e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797948926; x=1798553726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
        b=Aqvjl6y29DSZNbFx3HmaP8+jx5+jvFT7HsSows2ObyM5AAG85Gl1wuaXCR21dJTR0D
         uYgBLQCC5A8zgGJdLhrMvDxtIDRWRE84zGayyvCrT4aprjMOz+nPdO9o+HgfGSgUsjv9
         SgxBXPlVpwqev0EvME45oFTqu0caB1BQwiiam4yfAGn0Pr54wdINhmdXjIhbbZePKPar
         4wMoQuhGJeeDTQ9j+iq/iWVxL+bhU4Hw3ijoX1Oq4+wNOvWclELDEyL8EeRBhmrcnxGj
         WB3ghOxTuDCwz3NZPH5dBrN0OIuh+Y07KBtptktSxjVgQ1Rq90K+oB9gfDWW7ZKFzysW
         HdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948926; x=1798553726;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
        b=nIKP/XmNC4lVybwpnV5yAtpzicWqMNCS1M1GLfGrOv1xLR/tlA7bg7oB4MILj8owbN
         uVhNsuxJbCxlyrUkX4XjaHyC9yeAmLx6YmNGekHga30bAfeD4MkRXFstCtVeJV6lebj9
         vtUVsrCBZV09En0H+eG7rQq1JjQ8VUBUmypJnyoyGve5nk3ZP1NzMvIO15XEFnffPuu/
         5B3m/LFwmjHCVhbLGEcgtFnBlzhilvSCLlQfdxj9f/BY6xEci6YAyk7ejgAoTYgVcSO+
         yAJYF/TKWM3em+CaVOFkg4/2BSV9ukcnjtSjvUSq8cqAp+HA+ZYzv7TNnGc/E7dfZxt6
         WIrQ==
X-Forwarded-Encrypted: i=1; AL+hErH1XGCwvhfDhW2xIMg4nVOgMSku2hB9nWnXPMh44o6SogRFAWrJe5YVYa7yCdCsxm0vmeIvmwwl5L/zkMenyio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe72jplFEztE2xX/PXl0prFJfbOg60E2S7Vo847Ys0G9kM15oR
	LkkNWiKyabbcR0Y2FgG8Wb+9ze/7hYCLtoHuSKqg4H6bG22GmHVXdDDRbIregh7I6biEc9hRwqd
	BoaN7MgPJtunV34R21R9ZwqpuUsyduZNzwbuGRRGrBBttBXYCZ15io0oPjQUxSun4BPY9Zw==
X-Gm-Gg: AZFdTZe+cVJZx27dCJsApcHd+F6KibTeP9m2iIIcAsV2e1ZRXzuhCjL+SPMxPgaMGyC
	K3OrO8DNQxxcI5wMBMc4a7w6/+8+bwaUE3GOMLk4FFT53ufQAunRuA2yCg62hvW92v9ppEz582W
	avLjhsWQ84BUXr43PRYaj5AOMV8FMwfrncG8EWzbNLZ4axeTC7F53+bD/vwUmqIykBR8A66gl2B
	ISQ+A04EATUcQP6ftoFEiK0E+sPgys9YZNo/52pYka6DWEtL6ybw+hadwVvXNRqQvVejdsfr5nE
	TPl4Vyq2eRfn9MPNwKjRPILPEBFF4e4oKI670aEGD1/kLqQ709VvCoddl7pllqrXPzlRd/cd6+e
	HdvhUdGAoZU2l0VarBAcuVcchXWAn0TkccBu1XSDpz2zxP+lsrqgtHB233jLXVTmg7xmKkUH7CD
	SdIadMJwJ4RaDfFI/G4+fwpwdie3Z0+uD7MNPGhPL+5E2oV2tKVysBUzc=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr42279575e9.29.1797948925870;
        Tue, 22 Dec 2026 06:15:25 -0800 (PST)
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr42278885e9.29.1797948925479;
        Tue, 22 Dec 2026 06:15:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm272648085e9.15.2026.12.22.06.15.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:15:24 -0800 (PST)
Message-ID: <ec046c91-279b-410c-8bdc-1a08869fea38@redhat.com>
Date: Tue, 22 Dec 2026 15:15:22 +0100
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
Subject: Re: [PATCH net v8 2/3] net: openvswitch: do not record user features
 when the change fails
To: Minxi Hou <houminxi@gmail.com>, netdev@vger.kernel.org
Cc: aconole@ovn.org, davem@davemloft.net, dev@openvswitch.org,
 echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com,
 jhs@mojatatu.com, kuba@kernel.org, linux-kselftest@vger.kernel.org,
 matttbe@kernel.org, paulb@nvidia.com, shuah@kernel.org,
 stable@vger.kernel.org, tgraf@suug.ch, willemb@google.com,
 zoltan.kiss@citrix.com
References: <20261216104013.2701388-1-houminxi@gmail.com>
 <20261216104013.2701388-3-houminxi@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261216104013.2701388-3-houminxi@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 11:40, Minxi Hou wrote:
> ovs_dp_change() records user features before updating per-cpu upcall
> port IDs. An empty per-cpu-pids attribute makes that update fail with
> -EINVAL, leaving the features recorded without taking the
> TC_RECIRC_SHARING reference.
> 
> Record the features after the fallible update, and use one setter to
> keep the recirc bit and its reference in sync.
> 
> Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
> Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
> ---
> v8: Shorten the commit message and the setter and teardown comments
> (Aaron Conole).
> 
>   net/openvswitch/datapath.c | 49 ++++++++++++++++++++++++++++----------
>   net/openvswitch/datapath.h |  4 +++-
>   2 files changed, 39 insertions(+), 14 deletions(-)
> 
> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index 960d97c71fc3..944cd31ae273 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -1710,6 +1710,33 @@ static struct datapath *lookup_datapath(struct net *net,
>   	return dp ? dp : ERR_PTR(-ENODEV);
>   }
>   
> +/* Called with ovs_mutex.
> + *
> + * Keep the %OVS_DP_F_TC_RECIRC_SHARING bit and the tc skb extension
> + * reference in sync. WRITE_ONCE() because the packet path reads the field
> + * without the lock, and READ_ONCE() for the same reason.
> + */
> +static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
> +{
> +	u32 previous = READ_ONCE(dp->user_features);

There is some confusion that need to be cleared above.

dp->user_features is always written under the ovs lock and can be read
both outside and inside such lock.

The write operation needs a WRITE_ONCE(), but only the read operation
outside the lock need the READ_ONCE() annotation. I.e. above is not needed.

I _think_ it would be cleaner to fix the _ONCE() annotation in a
separate patch.

> +	bool was = previous & OVS_DP_F_TC_RECIRC_SHARING;
> +	bool now = features & OVS_DP_F_TC_RECIRC_SHARING;

Also please respect the reverse christmas tree above.

> +
> +	WRITE_ONCE(dp->user_features, features);
> +
> +	if (now && !was)
> +		tc_skb_ext_tc_enable();
> +	else if (!now && was)
> +		tc_skb_ext_tc_disable();
> +}
> +
> +static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
> +{
> +	u32 features = READ_ONCE(dp->user_features);

For the reason mentioned above, READ_ONCE() is not needed here.

/P
