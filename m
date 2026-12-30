Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622224;
	b=0kzgfdOPFefxm6MGu9jsjNIxxtz5KMhjuwvGlLMiajmjTlJAZBu18Grn2+BcoaDGvT6w
	 Qgd3wZbmjFH9IiIesiavhITY3I25ffNmYyfJC68/enVvcuTHXB2OSjapKnZUXIJkzl5Qh
	 5JzgyDAbNaJWshWEEjllq7qoSAPaPmdy4bxRRSqGC2gwDBWhF6jrLjpQ8i4ui2eFSOL0E
	 pYTuw2toGI2I96/6yn5jYj1iJCdWFv49bmGRaI9k0bkDLTmMLZyyRKg0bNAsJLymtL0eT
	 NLIToCRvvLDHgIvLoTyjdTJYQucky8ZwDCC6+ES8y2mImk/tZ8hPnd1TWQqfOKKiQUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622224;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=rxAf7BiDPdv4Xz8geo/vvlQHrXB6soiipsXpBCexHVTYBThqk03bhvEQd5qTpySjoMw+
	 kXRBbuj2bXqDroQr2g2BrjaZJzzlPqe/IdIsx4qU2gACmo+xzczM+4TJOfvHVnfX0aC0V
	 5QOcmYetgl4Jf/BJTjKSOTSY2veBvh8KAkW90eMOLUA0KKGJ/WSWmcqNOvpyASc8z1sSJ
	 1bRyinow/dSiW4sRoD5gD2ikWIOGuETZmNwr59Ci0xKbeAhAPh0/T9Y9xCX8AZydvH6Uc
	 WQCwZru3wYAb1vASBmksCgZw4+mJrL99L+nNIrh5QL9srhrbR64quy54iL1PiNOWNpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8018D606A687
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8018D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=feJcU1Z7CMijh2kNAuPbV3TWsG2f56bEB2qBs1eiRXi28+u/BjQyzw41upCL48ZvDm2V54
	KT6e02i0BezzOIxxexcal9dtuKmshErSYPBg6qJZGdOB2xPIzNH+cGjfbqWdutQmwWcH5D
	ngVfF+3mOFQHlbtnW1DQA18YCHK5178=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-rQvgn47kOFucaEnxLFehyA-1; Wed, 30 Dec 2026 09:17:00 +0000
X-MC-Unique: rQvgn47kOFucaEnxLFehyA-1
X-Mimecast-MFC-AGG-ID: rQvgn47kOFucaEnxLFehyA_1798622220
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso4479969b3a.2
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622220; x=1799227020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=rsxOTa69PBS+t4NPAqb+4/ThLehv7JShPyx97jKqpq4lIDcefggrfgitDsuKtyYmMV
         Yo/JQ2ilNSTG/CkwhAxEnmlS4CK/G6LMQ8TT0GeGIYCIMUPiYeZ9ua7tTzcB+PRgSVMd
         tCzHHIrvQgC+J9TKsUeK8g7eQ2VrK0TSwXMwQ8QeDLnVtR+5FPXhYKeY3hTOZCpZLojZ
         kB2jlL596Sy30xEMHWCRCG/+EinTt6DOIVL+Rgtn0lEq+fCobtNrf3Ty3/5JcABd6rvB
         ZqubcmIzb7PMfLPdG6+m1tOsnu1479+L7UwgmdKH8xv1kLKxWAwGTRskQiEK3i9RrTeH
         cxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622220; x=1799227020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=wfPByEiUM/fEzkqKOUHRWFDAZe5kPplKbcRmkLZuIW5W3lB72HG9hn0HBO5Fueq6Fr
         mMt9hlVDRuo32u71ckIPCyOztuJyv+85704GGNj1AXSTQL7ymexb165uKfKZy01nY8QT
         KycAuaI6n4NYBkZJkzlxh/NRKUjFQqX6PrbX7NlU7jJqaTf7aGbWvev5kHDFxy0+Cpjq
         vuGsjBwpHaiyatV1bwetiATt9gOkF7DQ5FXeC5u/0YW4wprCSdKXhyOSfeMVs6DhnxKt
         uvHnB2+H0xPy3U3A9Bo/GYISY+LqNS4wAYuQCcUxfTWzG2ZJBqeFhoM3rDBNWMSSAD8O
         quMw==
X-Forwarded-Encrypted: i=1; AL+hErFCjledkHRT7Ycj34Ve/4rz8hmSnjxeB5qbkP4OyGlno0D1DiIwEvd/9nIhneKM06HdhJqlp/Yy/pM0hOaYuHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsOZ3sCOGMQF/HgIeli4bAh8qkKjFeBcHIyoKtEZKI7pchUOG4
	wZ1uCFkMykAe5n1CfWu3mB0bTKZf9Uq0pAOuAEorqeONg6VbkIOP4FxhivTaKGV1akqbOaENWOa
	a/5xCwA47rLDPUg3I1WXpHFuTFKxg8uRKjBJ7DDGZgboQI+NTFZund0nyZcZiRUsUWj9+Zg==
X-Gm-Gg: AZFdTZd8k3JDKW62TaR5zX2AtFzG5BBXh6rVJj20bNn6s5+P8yw8/dT1sEAFdkp7xY3
	aRe6WhIZwUBnZ2TwqTAr/ze3VxoPUo6QHmTQsw24Kxjl67tEHxjQi1jm2CXfpx300uRGy6cP45q
	udA7SSxpcIGB4gyd/b9H46bOAX07Na7BwYLOuFRXCC6pZuexHVyVoSuShvJHYXP2oASik/ZIek9
	nxC0bioAgRXSRaFXxepmUj3AEHkq06YcNvb3+WSo552nxoZ0clsWTtTiHHTf5p7ad3gHT0Uef4O
	9RMjoPWcPYYWHmQiEV1BC2h+vQSvgwL0JfwIRTSfWM0wm2h03Jf8xJ/N4D75CCqqIbbkTEX5yCH
	R8xAGcUKClS94HIVDcWJz9YfbC4d8R2VxwLYxkD/tvM4kuqNKPz+OS8ZVANNTztTBVkyfl0CNpa
	gUxcTAwkwrSSO/s9Pc6PS38gCt4lJl5CcYZwNf0bRh7RiDpPhSfhkzgRc=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352712b3a.47.1798622219755;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352674b3a.47.1798622219306;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm24893122b3a.37.2026.12.30.01.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:58 -0800 (PST)
Message-ID: <95ac1b67-5ee0-4475-8148-abff90c3b957@redhat.com>
Date: Wed, 30 Dec 2026 14:46:49 +0530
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
Subject: Re: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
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
 <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..22e4d11052cc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
>  
>  	pr_info("exec from: %s (count %u)\n",
>  		kho_in.previous_release, kho_in.kexec_count);
> +
> +	kho_restore_free(metadata);
>  }
>  
>  /*

-- 
Regards,
Mukesh Pilaniya

