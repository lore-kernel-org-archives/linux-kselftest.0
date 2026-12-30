Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622726;
	b=cLhnJ0hhQeY6vKeH4/iyR1osuJNIoqZh76mh86TdZ//5YJS5Fb+nmfBsdOaPDr4GN0rU
	 8c2UJ557Cf3Sg2/wYCZ14ztvNX8dflpkzVfUWJcMydPO0oNHmsW6Ujik3DfWwzbSIHrEj
	 FvSzjR+7/yYXgT43XAYlRlNw96mB74LikYbDXPL7ye4e1k5t52FheBtczavm+1mRI/XIU
	 uf4qszxJ1KH6cyBguwXjzH0mFo1RrKdroHqZi2/x9yXXeOAQW6WCoNP1d2EJRmb72iZxR
	 Y4AmHvijHJOWSvxHN7CReBJa1k/KjbWHuWpDKnQFXcVeanmfM/B55FTQgtI6gYpe8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=s6urR9q1kUCzSIP0C4FlDwD33EEYzTHAatWBZMJoa3LjfpW25DzJX8jfSUh/vhle89xF
	 eEFraq+cwyFFH4+XkrlP+Qh/XSWpc/4rOqoOUiatkhKMawe1fC1wijkPVL3RywOV/iznp
	 RORWKvqcd2MZprZS4bVBNyoCCqczhAFjecKqgQWLdPpIQ3G9t+GcCpjgDPv/SwAOlpMvk
	 0xnVZ1t7r6AthN0rBuFQCvmfPLBIz60S7akpoGSgyciu5m1kXX//obLPvuNzMzRJOfiN3
	 diCuOdTnGYp/V4opOg3Jf5drv3+18Osb8TOo0gW5TvyAzPcRxJ2ywpLNawzNQE1oB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TLAJ1r31;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dx6jTvMU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA311606A686
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA311606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TLAJ1r31;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dx6jTvMU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=TLAJ1r316G7AYcc9vf4QvF/kEEAnbWV7lff076ZBuuKMS6P5Q32e59e4V/TNHLDMMZSm3W
	I/Kyyri0FlE2DgJ7SN9GED88S8qWPH+dOY+3tY7gsr2zu2WUcYsdf6AJsvpukHf7H4DTGx
	CKsho0BnnXNoGAEFAga1QSF12yh+rfE=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-Jok8g4iPNDOesIH8V8f9GQ-1; Wed, 30 Dec 2026 09:25:23 +0000
X-MC-Unique: Jok8g4iPNDOesIH8V8f9GQ-1
X-Mimecast-MFC-AGG-ID: Jok8g4iPNDOesIH8V8f9GQ_1798622722
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f69fa74768so70257735ad.2
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622722; x=1799227522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=Dx6jTvMUDYuDHg8fesbnacBJl0R5wdPoQ4RNyQPCI+JSuXol1PlorBkhdc7sC8Odb8
         665Lxz4F5Fmgf4s7AUHLTwtJDw2GpbDsaP1eGnyXZ+MUr+89zfByAAcwxuklx2NxXMZy
         YUVxIn4YMCuJrYcbya81/SnCCnyFj4V9TO/S4HOebikNLTISb7kAwNu+6Wrwh8DvIcE8
         DbLDlVjNBUCXwaFYfzx3ljsBUz20nYq+3ic2QZlbf4g6Q+46zz/m1rJP4Sa4AJQUipsh
         Eohuq2TNX3gKgGwiCS9MDqCl1fd2gCQCyYBTzyTnC31b8bZpV3NKA7EJSgVS4ddPv9Wu
         omvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622722; x=1799227522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=S6XmGYy8kBAO+Amjg8ePpyLEeemqRPoboGnNM1DwNQ4wdYEilebKMqWfBd5jGeb/Ic
         K50TvmV26UzW1Uto1kARezJ3pahndgGVOtuipssEjQlqqjwZJbRcWnTM9LyWO1aMJwJP
         LZvC1ys5o8SOCTOdMfx3/lSE1FGCfbNzghI2c+SlCcq4Yh4bqpWQzjoLjw9ublNbtDwq
         BUndRCvBY33qXj2gGh/zeSWKtJG0BvefXPygyB8TPQ0PBfhkjYXRn2qT/MMZjbfQ7cTo
         njikjEOKBCzi915hslfC+VCy7KBJJJx2OXT/5h7kyBwPSOmIz5c6YcB1Ob9nYg6zfrPL
         rtBw==
X-Forwarded-Encrypted: i=1; AL+hErFjwNwHyKOwG3ei+5QyM/crDAzJSecZ7H0nU4QcwBELqIozQeXBziDyLcpQ/dq3SCLDaJZDHma7sic3FyN3ET4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuZYupR85YH+0hy36m4oySadAus5OWPbUDOW7eFhwmR7AoIvaQ
	e67WpRFbobh89KyDZxuuAsW8qo3eFWnmPAK3nRuDTmZrFKCgqrjoRTIp/Q7QdpJIDXq1JIPKRK0
	Hdsd0MM+EBH0Ak4okox8PtnWLKyqN8CsniVmySXmwrR6glqOvXin1SxOcGnMgVaKLOxVcTg==
X-Gm-Gg: AZFdTZcxVDNci9/RHvf/FPaf3BjjlqP2GLWpiN8KOyK1mdy7Z7R283yYbdDlimKmUgU
	zuBF4ItHMa5Ct0BfpMRSQ9LxBsewcjXbVocmFU9/ZYBIFwS3nqfN+iViWphQZfsK9TA5lWH/Ok6
	us1WsiFeq4jH5VqhoE20at8Y+GDZI/vzeaMM/lT1Zx8n1i8/t/7K2vSH20HGExzQGgutCWOlSKL
	QLrgD/kX9h6MHqVPvN2y1LXNDg2cZG+vlP5F/uzgpQmSBLh+9eYguzwDB+vbBz4hDQzY7pL2Epw
	eE3loHkXhE5otnABUNqGUQMWrabgEz9nXBx4WXOZALi8SK0w6/A4O2OWRbj2t2kTj+xkKN0BDPp
	UzErFCRNnlBa39Iijfj6H/ZvH0bcA+FxboemIqbQDCt6xc/RFALsGAfv1LqSsqNypUagfPP1MJ/
	w1WSwKP0itIhZjPVArgyNLMXV0txG78PTGVMyzLQ57eQ3bq+wDqNh42Mc=
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211925ad.10.1798622721861;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211685ad.10.1798622721383;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm151489215ad.5.2026.12.30.01.25.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:20 -0800 (PST)
Message-ID: <12d2b189-5b10-4b5d-9c01-acbbab9f5afb@redhat.com>
Date: Wed, 30 Dec 2026 14:55:10 +0530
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
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> LUO already logs the number when it boots after a live update, but our
> collector can't rely on kernel logs from every host. Add it as
> incoming/liveupdate_num, next to the incoming state.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
>  Documentation/userspace-api/liveupdate.rst        | 2 ++
>  kernel/liveupdate/luo_core.c                      | 5 +++++
>  kernel/liveupdate/luo_internal.h                  | 2 ++
>  kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
>  5 files changed, 26 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 26f27c94990b..3d222c49d1f7 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -24,6 +24,15 @@ Description:	read only
>  		the underlying KHO handover.
>  Users:		system monitoring
>  
> +What:		/sys/kernel/liveupdate/incoming/liveupdate_num
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		LUO sequence number passed by the previous kernel. Reads 0
> +		if no LUO state was handed over, 1 after the first live
> +		update in a sequence, and increments with each update.
> +Users:		system monitoring
> +
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
>  What:		/sys/kernel/liveupdate/incoming/files/count
>  Date:		Dec 2026
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index d9d7b5f9a39b..1093406743d5 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -50,6 +50,8 @@ Monitoring
>  
>  ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
>  and file retrievals without opening ``/dev/liveupdate``.
> +``incoming/liveupdate_num`` gives the LUO sequence number for the current
> +boot.
>  See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
>  
>  See Also
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 27289ad969d2..1f526b445453 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
>  }
>  late_initcall(luo_late_startup);
>  
> +u64 luo_liveupdate_num(void)
> +{
> +	return luo_global.liveupdate_num;
> +}
> +
>  /* Public Functions */
>  
>  /**
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index d25ea4be76b9..24e488d0614e 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -118,6 +118,8 @@ struct luo_incoming {
>  
>  extern struct luo_incoming luo_incoming;
>  
> +u64 luo_liveupdate_num(void);
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index ab3f0f84b49a..a3adb3a7aa5a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t liveupdate_num_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
> +}
> +static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&liveupdate_num_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya

