Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808832;
	b=2+IWFdOgH+u28JbFvwLNtv+3y70f/RAzLL2BpxlC+a1GZ3/pVTslCeZm2L2uruYmNiC6
	 CaiBUqzDylqa3CKP5AHj9Q09RfqU6veGWzNhNWnJBi/KB03SgXEY40wmSUhb9bradYLHv
	 oQqtVFewrQYyz0GtRCsmarHbCrtAqRGbpmMHQ9anO2J2GiaPT1Sauf9Jcxfea9tMR+3GJ
	 wAWnjbKUvqIxs1BjwyH8l9hSltjaZ6zMZzX0h9L4DpInhLaiMX0r+A8HEw2McNYnIifZM
	 bW7W0B0mGS51Aj/SwIAvP5syicbIRRXYvQHDluNpzMKRQ9SjvtM6VyVPiwCvcmHK/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808832;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
	b=eBFKzVsZOPhb1C4ev7P8YRdqEQtwf8dm+BT175xkVIUnFw09z0fDEEXepNpBVrNZFCHk
	 iwmU3ugqo/+oAyuN5lnj9oZ+Nc9M7lUIgRY0jiUel6nKcTN7TaiNmmA8XKEf69+nvoCCq
	 0uKQ0c4AH0lsmDo3+dXCmYRWEFNs+9DTvFU4ofzhoA46yNSDBfGme/X7/ToBMOVPII09O
	 Zzv3nRVaeigRbhhzvi0wN+POj7OTAJL4RcS4VLhT7hEC5RiqqsFisQhTGFjbvsMXRjP0x
	 wmLCjWEz6w7zXfADvUlFdziSzBuABDCQJpklsRO2IZ6hCr1llA8bDl5eghqLpv/H/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ch3W3JIW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LWxehwtO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D3A606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ch3W3JIW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LWxehwtO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808830;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
	b=ch3W3JIWqAFfCmfswRNqHyuO8Gjsj3FUhKJB3fqlrh7zR0DjeL0itairJDS2ma8nnJKl93
	JSVppXOPWVXuUlZVSTDi6ObWGcQwKAo/mANDvHFpSdq/xJTFtdinCmvtMnUWUqRNlT4d+Q
	eISqX0ZZruUCxdNSvREvDmIK8Ic8s+k=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-ZbbcLWmyOtKD9Bef9CfATA-1; Wed, 9 Dec 2026 09:33:49 +0000
X-MC-Unique: ZbbcLWmyOtKD9Bef9CfATA-1
X-Mimecast-MFC-AGG-ID: ZbbcLWmyOtKD9Bef9CfATA_1796808828
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso3744985e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808828; x=1797413628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
        b=LWxehwtOUvsd1qX5HlPgTpy0z+dwWalUeadpGOTBoWzJ5aZHmuyVmch0sMjDa/WOL0
         BorJVzm8OCsPPCZjzUvses5mKaR0uOVeP1pSqHObIW+aS5nlucICUemwJLDhTr+nbKUr
         G5nDCTdzyqIkGuMLU1ekncVg1F+Faog2kZ1bo0BHqOPWOdt/cQCZdmJKkgLZbngJINpc
         lexh0TB+wJ6YjMHqPu7PUrO+mT00qRidqzjqjaAudYLIcBnnSUdg50DE06D0uXhTcl0c
         y/4TufxhxDyC2WSBYTVZ95gIV6hrp5pT4Ja1qp9iWl2UV54tPpxki38JwiiwWtjaR46Y
         oCgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808828; x=1797413628;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76W/NY7WWIUCnt9ZBRp8RXokIuPo7RDfiU9dT7QAhfE=;
        b=KCUWA9N+4ycRsruJ4pLPrmm1AO52hfxi8zMsiKwNj7KpJUfCw5MibU0w57Uk7pbBA3
         9+iCEvRWEFpCJpljblXB7Es7YvzvRmsqjox8564lJm6WFq73JrBFSf4xWgtgJDZdsyUw
         jF01zpK3maMA5TqeuJK0mVKWDMeD7U3SB901fvSocR+DHopPg8j+WQV6TMipt4h9/oc7
         2Nzr29O6aNpHHtMu6vD+b6N3w/xRFAFLHsV479xla6o/AhUKALt0hqGeywE3c59SEVej
         bwzHrWhAlPz2Lh2NApIKBhflUs3UVsHOCnIDlAHox7cMFxHhrS56MQAr37L/7GS+f7/G
         /sJA==
X-Forwarded-Encrypted: i=1; AL+hErFQmc1PBzmP6IOL8bqm6uOa9/v+mOTGc3pftpJ24aRtqqhFunfkAAOteUj10gSywrZF8U5xuGAhrknEQb8CtaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z91iCJc4z/bQyXK3QI/vOsjbYFbYxNI+h/EyP90+EfWzQuMhPES
	j5HcohphVAP4c83pU4dtRPHnYQAJLogT7e5/lfInQJl8UejNG5qcbztZoxpYSDtjhfe+BHT7JlW
	rmUBWISN5E+QZwxe9zk3aAPIymMg7DDsEGSxStf9TrZdQUaBFc/uH+QOZHhvAg0JBRY9Wzg==
X-Gm-Gg: AZFdTZe0X9y+JfrZ+pdmfdfR4Y1fLfWGQsdLaCjgP2hsQFmyzwI39XfORziW/HhcSnB
	96bejuETczLVVYMfF0DwsjgogOF3slUBRCY6VgjH1rHVYBlimZDa3q4KYdd2MJYl/A89Gv4Dl7H
	PmdSKXY7TrL+8pR8/9thausIb8IGK8Z6rqqT5sabOb9os/Vfj/BmgWJcKRnIxUbo4bl6uOs49r1
	kEaPqbGbsG+rtaYlz5fpxtEIpugkXqYdF8gTukqnaD4r/3IqJA7yUkRCYJuS+DFcPcz33CDYBPF
	JZ0JGcjiwlzxUE6MkhHKPTv9LoPvG7NlkpLaUzaOTxM/fP5k9NIvxc76Fio5KK9htTvUbISsdT9
	8cpRPNJ9t8dWQ8FI2TmDQe5gyWjPxFICxDzPTo8XqZyPPNL4G7+uMx+KqIvfD5qBuSJ8CUIRVRe
	sQGYv/E+opIoCUxazfgz4me1aTglbwKgsfQJWUhxS6pXw=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bc0ed48ab5mr37425595e9.19.1796808827740;
        Wed, 09 Dec 2026 01:33:47 -0800 (PST)
X-Received: by 2002:a05:600c:3e0f:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bc0ed48ab5mr37425185e9.19.1796808827316;
        Wed, 09 Dec 2026 01:33:47 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee92sm23710835e9.1.2026.12.09.01.33.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:33:46 -0800 (PST)
Message-ID: <45bbcc6d-98ea-4e07-a229-da7231160865@redhat.com>
Date: Wed, 9 Dec 2026 10:33:45 +0100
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
Subject: Re: [PATCH net-next v3 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> +static int lisp_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
> +{
> +	unsigned short family = AF_INET6;
> +	struct metadata_dst *tun_dst;
> +	const struct lisphdr *lh;
> +	struct lisp_sock *ls;
> +	struct lisp_dev *lisp;
> +	unsigned int len;
> +	__be16 proto;
> +	u32 iid = 0;
> +	u8 tos, ttl;
> +	int err;
> +
> +	ls = rcu_dereference_sk_user_data(sk);
> +	if (!ls)
> +		goto drop;
> +
> +	if (!pskb_may_pull(skb, LISP_BASE_HLEN + 1))

Why + 1 above? Either LISP_BASE_HLEN value is incorrect, or `+ 1` is not needed.

> +static int lisp_newlink(struct net_device *dev,
> +			struct rtnl_newlink_params *params,
> +			struct netlink_ext_ack *extack)
> +{
> +	struct net *link_net = rtnl_newlink_link_net(params);
> +	struct lisp_net *ln = net_generic(link_net, lisp_net_id);
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct nlattr **data = params->data;
> +	struct nlattr **tb = params->tb;
> +	const struct lisp_dev *tmp;
> +	int ifindex;
> +	int err;
> +
> +	if (!data ||
> +	    !data[IFLA_LISP_ID] == !data[IFLA_LISP_COLLECT_METADATA]) {
> +		NL_SET_ERR_MSG(extack,
> +			       "Either an instance ID or the collection of metadata is required");
> +		return -EINVAL;
> +	}
> +
> +	lisp->net = link_net;
> +	lisp->dev = dev;
> +	INIT_LIST_HEAD(&lisp->next);
> +	lisp->rcu_state = get_completed_synchronize_rcu();
> +
> +	lisp->collect_md = nla_get_flag(data[IFLA_LISP_COLLECT_METADATA]);
> +	lisp->iid = nla_get_u32_default(data[IFLA_LISP_ID], 0);
> +	lisp->local = nla_get_in_addr_default(data[IFLA_LISP_LOCAL], 0);
> +	if (data[IFLA_LISP_LOCAL6])
> +		lisp->local6 = nla_get_in6_addr(data[IFLA_LISP_LOCAL6]);
> +
> +	if (tb[IFLA_LINK]) {
> +		lisp->link = nla_get_u32(tb[IFLA_LINK]);
> +		if (!__dev_get_by_index(link_net, lisp->link)) {
> +			NL_SET_BAD_ATTR(extack, tb[IFLA_LINK]);
> +			return -ENODEV;
> +		}
> +	}
> +
> +	ifindex = lisp_l3mdev(lisp);
> +	mutex_lock(&ln->lock);
> +	list_for_each_entry(tmp, &ln->dev_list, next) {
> +		if (lisp_l3mdev(tmp) != ifindex ||
> +		    tmp->collect_md != lisp->collect_md)
> +			continue;
> +
> +		if (lisp->collect_md) {
> +			mutex_unlock(&ln->lock);
> +			NL_SET_ERR_MSG(extack,
> +				       "A LISP device already collects the metadata of these RLOCs");
> +			return -EEXIST;
> +		}
> +		if (tmp->iid == lisp->iid) {
> +			mutex_unlock(&ln->lock);
> +			NL_SET_ERR_MSG(extack,
> +				       "A LISP device already has this instance ID for these RLOCs");
> +			return -EEXIST;
> +		}
> +	}
> +	mutex_unlock(&ln->lock);
> +
> +	err = register_netdevice(dev);
> +	if (err)
> +		return err;
> +
> +	mutex_lock(&ln->lock);
> +	list_add(&lisp->next, &ln->dev_list);
> +	mutex_unlock(&ln->lock);

This double lock scheme is quite not nice. Can the lookup be
postponed after registration, to acquire the lock only
once?

Side note: I *think* that if you move the gennl related code
in a separate file, you could leverage ynl to generared some
/most of it.

/P
