Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238838;
	b=Bp/I5Nb37eEnPHxbArooXCZ61mvxJqFkev5Ew0XdQu6kJE1H7mbeREVfFwkeKa1pJ3pI
	 PYhxwuwr3sCiA8R7c/ZwrZHW5XfEtxPL3l5gFI5RCTkJmO7073cG4Z+9VbMcL2TbmpEuL
	 XVcQ8IshAPS46OcP41n0S2bIAiuTB12Pvgr7p8hdLAFJCP7a4ocQ8Nq9jvGSt30ikmcKR
	 IReM9sZbelbzpvrnwnDitX8HSIy0B/w41MSWGdYvJ3AS4EZX3Gy22IUmyHAopr5l5yGHq
	 JEd2CVi7V5NodILuH/JVZ33WAwTPR6MDkFRiRBTInrnvt2rUMicGPzpw1fffldANNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238838;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
	b=PM5IY4x/0klwKA7PQEoxp9NTgjnXXosE8by6cuEyRYhZP4AiSxuZzDRMcuQQWdDNhwe+
	 sMB0IK4UurCLw5bnZNtGk0diFD7E31Oz3QKXPJlS1Iw1iEbHVxH5rjpEUoRPqL8tqJDA7
	 WrIVyITpA16aumKStMx9ouwIVrghmOUqisJWY7TJ8/IrYJQZrrKwhHdDFMrs6eu7t+YZD
	 gpTzuWYVK+zqGhdr7VDJAG+0rFcP/ejM18MVWhKxBJcC+V3zFjxcTh04TGE5Gs2yqJy7Y
	 TlryoJ1EtP/tVjeyhvbh6/+LIXWj1ZL0pBK0a9GEmDBQx6k7/C3M4cn2nzjVBAphMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbTGcN1S;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EuaX5nDu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18296606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18296606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbTGcN1S;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EuaX5nDu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238837;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
	b=EbTGcN1S+oWyNWJXL1nXwa5ezBhiO49vfvfBs6HHgQtRGk/N0iYub8dT6c+jn4ZHAdnBLD
	o+ndsIEL3hQtwvfURL19b3mOHQhPuNFkEW1A7F0sgjGIueYn9YTsH4FwfMulwW+JtD7lCx
	SWrsDIWzZ0/gna3KI6J2TEZ793wp8zo=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-78-y1qfcP8aPUmsu23lfjnX4A-1; Mon, 14 Dec 2026 09:00:35 +0000
X-MC-Unique: y1qfcP8aPUmsu23lfjnX4A-1
X-Mimecast-MFC-AGG-ID: y1qfcP8aPUmsu23lfjnX4A_1797238834
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so1510475a91.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 01:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238834; x=1797843634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
        b=EuaX5nDulbFtUtO8Ui95FXBam82RxkjMvuKzxf2j/CWBIrVV0w3VQf1BPgX1Mas1lN
         6cmmnO8oWxNPk8YxYhvvJTdsE9sW5D2owwvi7ITAFN0E+m8+Pu+GFL9x3iIJ78fA35OI
         9WX6I23dQvyLQAKzs0bUUvB0WupXUrNBQsLcVP+bkGgUVBXqMdex3bsNC4XulJ3wPqv2
         LL8HR+67Z+TLs7m1YXRJBxQlFfG7689wtOs+QWRq8YM2D26l+eohOyulp9487PWx+ijg
         KyQ+C722YIZhCwzByD4SwdQCZEq7HyhiTm9ol883QE2Cu33jAjO07zz2MzgQFnj/huD6
         pp8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238834; x=1797843634;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa0kqZ+2O3BN0koVC7P+U6WEUA21Bvh+ete5sSnQWNw=;
        b=1y18ZpZ3Mb9HluleK9NEHkTjIo+S62pGi3QjvSeICgMXzEPf0tty9Hycjk+5cvo1Cw
         rXhT76wnmD8eu7Co8ueV8coW5GPiKiVIT1205YpRdQr8ulBhNdY10ToXboo76kLYUQsz
         vkC92v+vDioEuV/sG6Aar8zEYRF/Ag/gbrijR+hsaN3k+ymvNEbMN1iloNcsetGOoFuV
         h6iZVLTGJbaaj9Ew8Bc9h3VL+yrQLbnL3P5FtNr2TgHHbATHCNhC+HdOEEP6ExzYMWpO
         UEg0nct415XIBpMjANbG869DCMPzmfjQLcR6vcBHwyzIckg+l5Edxzlsi2MANyTC6gwa
         nz5g==
X-Forwarded-Encrypted: i=1; AL+hErGBbRW9ZMFTBzQ+4DAV4jq0+rhLk+50C2AUdhNqbZwFqiVmjM10lOObT3wvdQjBiHWNFIyljt2w6OJ+TfhARQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE479Kso7CFI6uBM/Rjkd1E4IdjOdrhmC55q6ffpXzEgFVTJl81
	1xzS9gZ3ldzi6nXx8uTZ67sor+Bzzwu1y6xvBiMU2MHYKnek0t2WugZ1PjsDt+SxNudEiPpQglc
	L9EcU3aKPJ9WTITqLdhOsPQCH5Y9yNsqcmxdZaE/9P2ZdW7XElj4XHzmJ1d0pgAThzcQHrw==
X-Gm-Gg: AZFdTZcqUFfDXcswAlFEqwjyGfu/BwCvqJkTkzgV3v5NUgo5SWqgsV8b65Qa6UX/OYj
	93J86RzlLOfZqiLKYYs7AmKxGdXsl9Qb4/SWHoug4qM5qjaJwWZLyJLvOYjIgwVeFRgBcnxYxtP
	3azDw6f1VLKNuYO0KnkqPy8GPNERJR1DcRfD/QB/3H/TfDWbY+spyv4f3jcWSngw8RMqduliC+B
	FJt5AXKGCMnHy5fW2x4SPRceeBMh0CdvV/nYAjwtHfL3lSZXS+D60vMZVz/d3cWidwOXl9h0Ltw
	IQS0TVo62jYU/EoMTP14hsXzpn5Hgy6qwufDcqssWq4IINtieQBq2jxNJt/VF0r3XTrLschqOK+
	3EXQH2B4tv5DKOuF1X27S4ONaeFciMiu525kXYLyM/nFtwlh8T6GCCBWWvonhJwtrmoy6
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr4948301a91.17.1797238833632;
        Mon, 14 Dec 2026 01:00:33 -0800 (PST)
X-Received: by 2002:a17:90b:3f0e:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b8e05c038emr4948260a91.17.1797238832545;
        Mon, 14 Dec 2026 01:00:32 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm17128317a91.11.2026.12.14.01.00.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:00:31 -0800 (PST)
Message-ID: <bae7b87d-5fde-41a6-9958-da166f6110e5@redhat.com>
Date: Mon, 14 Dec 2026 14:30:26 +0530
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
Subject: Re: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
Content-Language: en-US
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/26 11:53 am, Chris Down wrote:
> luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
> the argument before they check that the command matches the op in its
> table slot. So a command from another driver whose _IOC_NR() happens to
> fall inside the table gets EFAULT when its argument is NULL or otherwise
> unreadable, but according to liveupdate.h, this should be ENOTTY. For
> example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
> 0x40) on a session fd both fail with EFAULT.
> 
> To fix this, let's look up the op and compare its ioctl_num before
> calling get_user(), as fwctl_fops_ioctl() already does.
> 
> Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
> Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/luo_core.c    | 7 ++++---
>  kernel/liveupdate/luo_session.c | 7 ++++---
>  2 files changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..0dc6c1c81c10 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>  	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
>  		return -ENOIOCTLCMD;
>  
> +	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
> +	if (op->ioctl_num != cmd)
> +		return -ENOIOCTLCMD;
> +
>  	ucmd.ubuffer = (void __user *)arg;
>  	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
>  	if (err)
>  		return err;
>  
> -	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
> -	if (op->ioctl_num != cmd)
> -		return -ENOIOCTLCMD;
>  	if (ucmd.user_size < op->min_size)
>  		return -EINVAL;
>  
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..42b70953ff92 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
>  	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
>  		return -ENOIOCTLCMD;
>  
> +	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
> +	if (op->ioctl_num != cmd)
> +		return -ENOIOCTLCMD;
> +
>  	ucmd.ubuffer = (void __user *)arg;
>  	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
>  	if (ret)
>  		return ret;
>  
> -	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
> -	if (op->ioctl_num != cmd)
> -		return -ENOIOCTLCMD;
>  	if (!luo_ioctl_type_valid(session, op))
>  		return -EINVAL;
>  	if (ucmd.user_size < op->min_size)

-- 
Regards,
Mukesh Pilaniya

