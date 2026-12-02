Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182176;
	b=B66KQ+Lh4BYceqfBEiG4x5NoAIXw9yMCG56udzWhSj0bJy2G7qIX5JoKQ/K2EdqeQFjk
	 b07xk5r2r4LOfCkR4bJ8RAT+KSIH2cpcVbupyzakkkAW+waphpZOtlC6WBWLeDGipu20B
	 9E2Uhh5WmTzYmJx5zUYz1sz/X/BASfqyoVctyIUIIpdOnsePW0ei1OKiU98EzjWdTShDL
	 8jzlUvo0Ldcw8UGEJrQz2o/Fq18OOHRLgxb0JFutiTBNnKo21il9Xp0gMZXvO6bObWisw
	 aKz2vuvVpYtzOYMUx0PuH7x24wRnulJI92BDoYtkfylxPwnqKd8A7jdEusXFTvZyXVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:X-Original-From:From:In-Reply-To:References:User-Agent:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
	b=oM+7wSbclG+Ryma40IQ3djakArmuC75fclGhxJQlHOSiBsjlSj/Xaw5AVjSWgmm3KN7v
	 fkNK4Oat5fCyHdY296iGwN6J0mz+8/8oYOY/9I+I4Gp5Zen5iXQKofZzbpBpfx7JUMydi
	 fWsW01FqZuZWU+67ecMPRpZ2ig2XIaI/rkOYJ89R9qacFw/XWDslTg3Jvi/2F/JBEPTdH
	 YmUH/jYyLJTCYXaB367WZwGD4bXSdV+aQcHnpbayjF0rJI9H/s7NqeNgp/oY6mYRJn4wQ
	 K8EuBtF7XRrCD6CabAe2SgZsCcrQIvwh0T5Np2c7P1Hem4KaK5WFicx1eBuaKqg9Oag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249AD606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 03:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so14805376d50.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 19:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182175; cv=none;
        d=google.com; s=arc-20260327;
        b=HABqwgo6B2JWYhDSk4FxjF1paqWiDSCNetMGpeWnRXnVSTcWeGYGEgf+cofInuFCk7
         AcoRWuRjBfvDmPaaAKz8h1RDACGUfqOK9SitlfCjIfigyy2yy7GLbZcXj+FUBQfXi6nY
         VogNatbQCImiVVE2DvqmnCGuWWCz6GXWc/+HSuXLjoz7WdJp7xtCWoi1FqdIY48hCiia
         NTGqwh+4gBWSMVC4lMQvYWWtgSYyk5VwRQ2WLJA3KUGnJY8GuRL/3tzBosiA7sfXvKTN
         HYUphJ2o5B4rGnFHzE2OETyM8f7SPyJUJQMgwctz8pyPZEn8eNuH8rC2jew7kLhVeujM
         RgAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :references:in-reply-to:from:mime-version:dkim-signature;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        fh=whttvi5bud6Gcs4bWznBlmLWOa7h5mrtDyYr6TpCZlM=;
        b=XqVWEFgspDt7/UWfmhWnms5O5by4HLtnx31rOm7BxYCkr6Y4ZVr4E5Q9N70/Y5gLLw
         IpBjQ3H9G09Ijx1Xad2rKfNWOTUnk4k8V/ZuptPp/BS+ahZlWfHR0281YNY7wlUryNqv
         /lvdF9ABjxOu9z/nVt6XROhNUUm5brzEx7aW7/VVSWlIXsakoDEYM/ResTTvQm5hf6rf
         PJynk+7gOAChvpENWT0FXS+QDqlnVc3JiliwatJhltA+oviftWOTIMs6DFIKtH3hpqmY
         frvutClTbmXIbVXIvAYYdmIOUDnGW19IVsg9k7pMOHeWWaSt4+QtBnQAEs76YxyzMH0o
         q8RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182175; x=1796786975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=MvTa9N2CQchTSgBqfae3SksusOVcrbAlQkxBgDG7nzALvlc/DHWD4opnE6KX4AF+cj
         mxf76oDUjnHccKmEI479ErDPzHKtMduW2KGPS+oliJLz5r4ySw4ZqA/RLP1+28mPFks3
         TkWFWlZuu1BucQN7GzrFvf2Hy03d2pngw8kpBQuSyrEjeOMbT1/wxF+VpWahurmp1CTC
         sqYr6ZjlDtxOqubSUwRJMeUegfxI1xHswx75opjzT8+qTQvjV2JM2fEgRoYDVj0jfCxw
         Sn7I3XEjzrljgsnJHvn7veBYqhaqzq1nx4LFwTCFAJ27ee10oddoC7Moel5b+VP5uPsM
         jK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182175; x=1796786975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=G7Jz2t6xBMn+Iecr0i0op8kB5K7J8EjXinxlfRnsZyVHc03hwuvnYZoUnBUgOWfnFe
         trx8YMN4Kup5RqEnXo5Q6l7XZd840zkY/KFHdayITzWjKhhkWaO+FXfaubcUPyPGxEZS
         QjG3kFkAdN/gqBHl0ga404tpBFanj3DlStG6wS83OeSZiq8ubZ0yGvmSYT338sndr6Xc
         A1y5qfnHZ+NI4Cgxmz33pVjqTvw1JcItivlXBGNx9bfmWIu/5wrFf3sLV6pWpQpXyJnJ
         LGeB8nfziLX6e2UwUB/gofb2MoasXBjoEe8+zuMLo6B7iMS7jWkuQqNSZdcsMqjBYOd7
         dtzg==
X-Forwarded-Encrypted: i=1; AL+hErGnUy/PBL6uLqjrignUWx9+TR9W3vbvYZ6KWa5Vq35kpNsELqPkNuOOyFRB2TvIWvWyN03eTvd/RlTpLputVh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HT+6hfrlGFotvrjtSH4/oGhP3h44ybBp4DeZK55jr9G2b8ZTi
	L6k5tCLsMbvE2yStbKGBRejKVzzsnSRJ9pGFhqNIF5dixxFMJFx/w52fTO9fT4X8ceszzYOtkxL
	gO0mhEjhBNTyVk3LrW+WSK8s3Alb36DzfSHa331/1Vg==
X-Gm-Gg: AZFdTZf0HBM0FEum1oja07jOO/FAX1GbvBTqPpt4u68d9zhEwEN3qAg/j3gFXGMpqgX
	NIYz/JnVYxAiD2dxp6/S7mMCzNSIK8S32pvLzYBePP8CKa6ZC3P28gbkuZkYfHJ6Tbi9FatAI61
	6cwKV9MQmlkit8LjnQimGO6u0DHpdT4K3z4CAkN+YAASM0Ny/pl6hFfPCOYASzmkzodgKw85Djf
	K7lO2lucfktIbi9nrgntPxeY9Me3wRBrBzOpZN9ncd1dP9OwXoxUd6QMSvXKtsUqqdyNDa26K2d
	RqgJQGptwKE9vM2wzdM6kEBkC/0mzbCnTLzoZOFOMlhe1Gk8CrSKXyNEVGfyNgxkVaZwKSZpmjg
	5X8XJcEkHUZNw2syzUng6XuYagM1hUoApId/+Jw==
X-Received: by 2002:a05:690c:3505:b0:8b4:d8f1:cc92 with SMTP id
 00721157ae682-8b5204bb88bmr140281087b3.60.1796182175115; Tue, 01 Dec 2026
 19:29:35 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:29:34 -0600
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-16-zhangzhanpeng.jasper@bytedance.com> <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
User-Agent: Mozilla Thunderbird
Date: Tue, 1 Dec 2026 21:29:34 -0600
X-Gm-Features: Aa3M54pYsggjxD4MnuK4XStoCyy70WYD52t0R12pUj2u0KmvwpQsbkCzTw6h-bQ
Message-ID: <CACnXVnc=j1CNvEcsq_1nrMyV+L-mfvg-AEh7=UHrS+wKRXnNVQ@mail.gmail.com>
Subject: Re: [PATCH v13 03/11] riscv: sse: mask events during shutdown and kexec
To: Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	pjw@kernel.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, 
	will@kernel.org, tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, 
	shuah@kernel.org, yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	himanshu.chauhan@oss.qualcomm.com, alex@ghiti.fr, anup.patel@oss.qualcomm.com, 
	conor@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 11/19/26 9:44 PM, Clement Leger wrote:

>
> Can you please factor that out in a single function ? both functions are
> doing the exact same thing.
>
Thanks. In v14, machine_halt() and machine_power_off() both call
riscv_shutdown(), which masks SSE before powering off.

Thanks,
Zhanpeng
