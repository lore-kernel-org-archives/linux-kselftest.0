Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312399;
	b=C6DndW34kqx4tD7rZLqwSoKC8zA7CbySmspen4bEkqyOkFWS8dz/bfqeXXARzIUyuoF8
	 1jjGPK19LJveu5tkqMiDhZ5zUW8dTlFTHEaeIoxYUMyqzJeBRQKQ0GVS/upDCB6MSsk/u
	 my89mMJ4W3vL4yoYwztEvo4df8RRwlGJSiMpicJRhVVVteXAqP517NayN9Rup+Qt4BWeA
	 usQE2LzieoIjwW3VrBTpeD378qPJxQuzsizoH9MrHrVaWK6+Aw0bsTMCTiJM2HDJaTt3T
	 qKCYVT02kjbHZjEgnqju75RmQ9MsivaVvMtBuTlTLbH0+3rHzNrgrA3Yen9oSC/oO+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
	b=Va0hrHxxdFVLOt9KHfhkPIISkr0H7qfhbFcqBaWFL6Gv8lOZ8qtH75Z+TJmVyMcBfRfN
	 KI9slIKOzR7TLMel3bPZfDReI6prx/ucA2ZClcDJp3qzicomtWpnF5uNppUJkz2efqqyd
	 1DsXJeEpG7+wfawTQT2CB7Z7ITSkW3R1DZxicGIfg71qDlqwqoBvWH/JqAWlCRhBGQUJO
	 yAGNw1zUUx62StL2R3WJsl6McbEpBkW3sEmMAKQPvniaV4HogD4qoG550tH4nw11RPuqn
	 w7cFa3mNrvDNKX4JBgM/Hs85KVmNEX8mG8zpoTdNY2gWSJ9Kfkox5zuVE/+TlGWEeFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VQll573m;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BEC606A32D
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 15:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BEC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VQll573m
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862df509ccbso7324553a34.2
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 07:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796312397; x=1796917197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
        b=VQll573mwOMD9GEVPcgVwypCyyCUdjXh3jJnAGzzSy/aDFoiWFql+4hj9zrE8jx+NB
         Y78tV9t/zVphN+NKDmWOEvEMK9l3TME04qwge8uz8BlbMsf/4bd9PFuKlXKTn9vzaHGM
         tZuDF9ZJypFOQlVIHm8jbEzev8RH/CZbB7+sQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312397; x=1796917197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
        b=LpLyd6VTXhia5F9HwFgAlBo8b9tRX9nswZiyra58r0VCRFwMeRBD616dl+ZSVfuxro
         77SMdnhgeBy7UhpmBL0wCAzJs6Dowi9xTkg4vv5Y4aBGCQ83Qpds8tCfunkvRjlbJdJ7
         isfFJH1dqjoiQjH4pOP4K2/BpboWcrWuwhhQNc8pqi0be1UBMLpEZneojrusg2ag3WPf
         0p+YubYegfQcMNXzccnQtKr4K0EdBgX/L91Cc1HaJINVtnD9Tb4M35mdEEuIHZIqHQ8S
         A53bqW/MvaDhqGl8CqAdUE/CDZPw9/D+IFBH/y/WkY+KlB3Jffgafk3Uc8r5s4UCNDf8
         qCWA==
X-Forwarded-Encrypted: i=1; AL+hErERYdbBZmNZ/VBsJqgtlG2zQP184rRE7k3OSw/R8zKtFSwQ65uNPxiMrcR1S+UyU/PYxxNIEpQg0s3Xksbz/CE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PGRqVpxELzO/Zxo0RNrIK0puq/i8PUi37arDIriZYhQUzvatP
	fp+7yqQu2yg/RrC/IyK4/HvyRG1WKMp/dCTMUNWsr2FX8q+Y4mlsmRx1zPurjmnmovp9d43wk9r
	nXfOARMM=
X-Gm-Gg: AZFdTZc1GmVF7D/qs0t6z0Cjjp0mCRbFfyPrs24RFSpuRVzygtx6KbQncA+pg2gSWUV
	ilNG3hWv4H95YIMskOdxiUhAo0nit6dyr8p7DfGg0VsdNpR8jy5mWHDWOHilfRGA48nbkmZHnC0
	HyR35H3dEifE2euni2sHqP1UbUjQ1gWr2zqyzWPIJPPAohKzH20mCOatdkA0bhyMpEMFEGfx4Um
	LKwWiVksl4q6gUBOU5Iar0AYWSJmUrBCGSO4K0AbMI0xoKsp/H7itoIqYb8x8dVRZpGPD3nWMby
	hxxreypyhsRM3ynv1k4Owf+zkR5hXdnVz82Bp1gE4Zs1tBe/jVOi0StzArMcnxRMsTiP4Bir9Fl
	jIR36tVg4DPL1JI7NWxskG3NaIJuldCZrg5UhZ/nA/spMgPB63x0tkPf6KShArU86qKJAu5tLbL
	E4uHqaUyNOxHd6ZNps917czilEHceOHciofEMSaUowiIM1ySA6J2n4NTm35K/FS+iiJJclyYiPM
	aaeoh8CNkAjrcu4pS1+AAU6EiP7navJpf97fISx1IbfOAq6hBl9KToDDnw5s7O4pqNaCojCzN7n
	WzE0YhqqHZC3GPQiOWpSjeevn7WWS5aIJ67Xcg==
X-Received: by 2002:a05:6830:84d3:10b0:863:161f:266b with SMTP id 46e09a7af769-863161f28fdmr27889526a34.6.1796312397015;
        Thu, 03 Dec 2026 07:39:57 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm35478507a34.8.2026.12.03.07.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:39:56 -0800 (PST)
Message-ID: <1b5ae9dc-41b2-4335-8062-3a87e0456ec5@linuxfoundation.org>
Date: Thu, 3 Dec 2026 08:39:55 -0700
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
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Shuah Khan <shuah@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2>
 <20261124091833.3c3d705d@gandalf.local.home>
 <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
 <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 18:41, Masami Hiramatsu (Google) wrote:
> On Wed, 2 Dec 2026 10:37:33 -0700, Shuah Khan <skhan@linuxfoundation.org> wrote:
>> On 11/24/26 07:18, Steven Rostedt wrote:
>>> On Tue, 24 Nov 2026 07:32:32 +0900
>>> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
>>>
>>>> From: Masami Hiramatsu <mhiramat@kernel.org>
>>>>
>>>> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
>>>> parameter and reserve_mem_find_by_name() are built unconditionally in
>>>> mm/memblock.c, and persistent ring buffer instances via trace_instance=
>>>> do not require a separate Kconfig option either.
>>>>
>>>> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
>>>> selftest config fragment and the boottime test README.
>>>>
>>>> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
>>>> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
>>>
>>> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
>>>
>> Masami, are you taking this through your tree or do you want me to
>> pick this up?
> 
> Hi Shuah,
> 
> Can you pick this to your tree?

Done. It is in kselftest next now.

thanks,
-- Shuah
