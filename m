Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233072;
	b=QLF/oZtTM0Jg8qhnLLWmlQjq3UGwZVzdwxrP3tarX1DcbAPjk9rIS8YtbHdT5fGmp0SG
	 g/4a5XwGjOlEJ89lGUPga2SWo3vzSnOQiCm8vhuRqTEX6Cl7cC/9EJ2pJHVC4llBMRMxY
	 V1l7oKlGai82DaIT4HrwN6BO7INUj6ajpEvos2PG+OncNOJLN1xvHOoszX4XaWp13cjti
	 KI+xok9YISHcyhXBsT8iLOeAKP2XItHhWMKZ3Ihz6fk41QBPxJ+vkNKd1e547aRdQTtqc
	 MpttBDaTTP9vRhWryTS55eTvcJAe8nF6yqMeYWM8oa2nRBGEVYQdY4A8ZEf7LhCP+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
	b=KiloOd8sghR+qVm/IxodEPcVegX8X/wh8uOmCGC5qCCzih/TJKWVdrbMC0mJd3BGmwdl
	 FDLdvHsB5oE+gLb9ruuyB7KSL0nEnaK1nckR6j97lowdnOG/hU5xIgLh7WwqiotImFKY2
	 c/bhc1xeZckTnxKTHrkEERfiYaEz43NbTn3VAcjYmxovOm2+QDddcyY6clTpz1RBtda3k
	 dJhSYwepiq3ded7CoDB+jykimFkwIRLaiT2SPh3u5Zx2sDr0lTy6pIOdVhpvxC3AW8gpe
	 HnPf7skGnCI7vSEgR1uj35WfAMChAq2l6/A4yApbj+wwnP0424YR8iNiGsT24RfM9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VwxSFcXR;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A517F606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 17:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A517F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VwxSFcXR
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-847ac7ccd85so7442065a34.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 09:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796233069; x=1796837869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
        b=VwxSFcXRc7QiivAHeYTmkESO8e98AWG35c6iBUgwKCkxmbSFIrEnWacZOu1Y4B36hW
         eSv3om0RgVjzSP7mgIz6vTQB5QXy4qVOKhSROrGUYKTs9v5vrd8ogu2DB+Dwy9wMwWat
         Brj6+pTyqQjp6eBr5JNdeznSmSKZ3n7zdYD5M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233069; x=1796837869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
        b=NssA9xNQrI1o0r4gxYAhcWkTkr1c5SWW9iZ4dGmne+mm7OSni/W3Qd0kJr2OdECV5r
         cFRGBwkTq4pfGG0fsda2h6SG/PDCfVfbdVpjMRteQ970sPzb43XJ4zwDgQAbQoYgf2Eg
         a4lDlXghZfa/zJx7u8LUrrnVo3/6RSjdIG4OVXOsTq5/5UYj9uFQXUjYEmjsQ5LnE2bq
         BTHGHF6ZimUdYft+oFr3c9J5G40HN19Su0KNKKXRHFKc1GtGozVVNFFvy+thKuPgsasV
         bt4cYQJPNQ/8zjQgcWsqvscvAZz7l713pQ+bjeXHCIseMP+3W/GKXnSRCb9B7vCyfkCH
         d3Ug==
X-Forwarded-Encrypted: i=1; AL+hErFxvaRX9WC5iFK3+t0NtM+kiAuvbzWvIkVJi5MslgOBxzccdbI028nH9BcnkgE4JP2oddHlgOBWrC9E6L+dNn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8p/dPfjvA8rbYPrjU1YnUkNuuM6xA09uldD/jI2u30Y35iPzII
	+ByKKaaaDD/yHy/Az87D3ytqiCAMhc+LlGhIVXFg16+Ma8nQ5BBHfNKStWuvxf6ZEw4=
X-Gm-Gg: AZFdTZeSI25f42UcG8j8J3Z3dLC+gxatkHJojbcxV9PMwNnYsjVV3JM8DdGkEia2TuZ
	+cmDE9XEf6m5wzRRpKGnskMXfLg25RsMj/j5zv5fiuXC95YY+up8uWBq4FAd9vgcSGoyEeKYHWm
	6A27LAN3oLMOc+4MwdqJEbfQxtEPg0oBPoSrrHD49mkl83tr5QPEk9Wkdv9Ghv0p3yrastPmDNH
	cfN7T3yAZmBU8sUik9DKq/PEgXnL/tJHIT67i8bPd3UpRLk5Vmdpn0thji9JrscpmTDArrcE9ON
	km7ktfbhOI6Z+5kAe+uGUorXexH9MLN5QuI9n13Ps+QGP7cuA1rjaauFlWXUCbXCpIXKbBKfd/w
	i13nDnaa3ELEKP439joN78SOK7WUCr+TLeekKfKzAs8IbxpU8nF/nlzAiLeCJQKC2/6+uXkEzhd
	Jo5KrRWvttI8fQMO2tnqb+0dYaV7EBxvmyTeXqDMW7ggURqP6C2Fz+qJXVypMqY3AM4XrgN18AD
	+rWoefnzdeeDbG2AY18H3C7/H73M7XZ/9wDQwxYc6OTudvqQRgEpGFq/2/JeZmoamAFO83Zv5Ph
	AhqKiJM419L8wrZg3SDJHoxOyCQPUp2tbFoaClw=
X-Received: by 2002:a05:6830:2309:b0:7f6:ec23:7956 with SMTP id 46e09a7af769-863152f7039mr44215653a34.2.1796233069627;
        Wed, 02 Dec 2026 09:37:49 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm28533173a34.23.2026.12.02.09.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:49 -0800 (PST)
Message-ID: <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
Date: Wed, 2 Dec 2026 10:37:33 -0700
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
Subject: Re: [PATCH] selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM
 from config
To: Steven Rostedt <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2>
 <20261124091833.3c3d705d@gandalf.local.home>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261124091833.3c3d705d@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 07:18, Steven Rostedt wrote:
> On Tue, 24 Nov 2026 07:32:32 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
>> From: Masami Hiramatsu <mhiramat@kernel.org>
>>
>> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
>> parameter and reserve_mem_find_by_name() are built unconditionally in
>> mm/memblock.c, and persistent ring buffer instances via trace_instance=
>> do not require a separate Kconfig option either.
>>
>> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
>> selftest config fragment and the boottime test README.
>>
>> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
>> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
> 
Masami, are you taking this through your tree or do you want me to
pick this up?

thanks,
-- Shuah
