Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276211;
	b=r4ZDQsWnslR4KqO5w8EXILTYZDRKkwkJtQrAfvgysRn77BNtRdp2U+6HuH7NfxbwiLGN
	 LUNSF6yHxij4I/N3TfS1AN54Fd8W2C27iUiv7UNvyORgVS3fjqKmNa7mGJI7EuLfqmFHJ
	 SMnCIwAPB/5MgNye/0KCZ/QrnkhW4d7det8lFA1ruTL1fdh2Fn560So2x967ZarQDhvPM
	 bhzzKngepdcaLGjlnag+9vvF9gJF0lbKSI4yenZO1CTxKcvtn0w+okY4dSMcZR1e8Cl1E
	 HhwrpOkL2pp7KciwUXtgJkhJJeb+9MOZW8oTxsprJ0r3AfVV84gOmiMZ7H7zWnavHRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
	b=eHzoTukvTqDnqzR86VkrgEwRc983iVGlFa2wnJRtB4rV8KC6F5yS+6R4ClquxJ19LXCt
	 U1P3VYYu9M9ADITDHqV3H876DUiCN9QjzfHd7rHhUEsfYt5Bny1rssF8/08nhrrJXJXgF
	 a2gsCTpnUZ4lqVFp+yFVfjkcrPVCJlMNMAKnJP0LFDgxzLQbmQmmouoH4G3ME3VpfXQRQ
	 LPrJuMToWZ0Ip0KUwsQftRHRUDTtAnaa4jCb4ppOFRs5VxRzq5A2QpUVlZMPcwTTrUJq1
	 tMXKLZ0pSxwblpRb1qbO6cly8jb0fb3Te3c9ybdrYtefoyk73mAbPqFFD9m+PHazGKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2hePNUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580CA606A322
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 05:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580CA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2hePNUn
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677bc4704cbso16140319d50.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 21:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796276210; cv=none;
        d=google.com; s=arc-20260327;
        b=PpXmq/CjZ7MQvsJQ8sGz2KqmB+LtZpRThn+mB5YqQFo4k86SssrBbvtgvUvFMKtsAt
         3RhuZoneDX2ensd+d3gusFdRsPWUGdWmoGRRWwd8KanoEh9phUr6ayp81e2RxBJVhD6L
         /+N28xoqQA5J6wbWwDhbh7PsuSXuLmmo+WaUtKK2PEdRaLdtGNYZ4mZHOrqzC/RH8bsF
         fMtua/49UUVruGKPU8cTBfjCqPk3L5KwUuyKXiZBIVqDkmUmXqX/ecjysxWlDnUYbl1r
         vQ6/RrX1NCJh5apmilRaeSxma6MjLivA5ye7ZQc+HkvaqeW5qA4SU9ktE4+73OxlCeLq
         JQxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        fh=WcjICY4JNDndziPXJVYdeJCVthbl9z4/b6RaW2H7WaM=;
        b=mhASKInWwuOqGtcr4CKS+AqXdvxpZj2cbMRYaZKOuc3Ni+9Mqau7eTrIqyiv0wayXr
         ddlqM+4Q9Q7XrMu81j23qpcNqmohuAlgfuPzdrEBW/zdmkXPHnKhe5xQirgNjwn9AXjL
         WoGt3nCpTSQBt4tm9oS71MqwSlIfgt1UEWkH9KSingS+oz5hWNnH/AuT0YKRsfqzgNVc
         fCluyxJHlsnVVxJWyArJPvXoezdzGQs2I66gXB5Zu275M70utORxZ0llxlYLtkVCG61v
         st69ztpV5Gu7luTtBSbRsJJF8lHEzeER4tRhGgPjAc//t/R251qyvInYQ3CPtuGHZMdK
         KK/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796276210; x=1796881010; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        b=Q2hePNUngD4zsP3KXs+RBRINYOEvt31N/R/q/00A7Wda8/JKQBiGqGK/Fdw03Rmauw
         OkXpHPTpU6qtKYB4HE4SEWBndPs5Mkm5bGOA06x54KQOWk+Dw40QGfzHxawslayL0yZ8
         vhXFab/SQrP/3sOKvdcH15XsmVUx/lzYIE+Jov1gkRZrsq9M/p2MIg8QUebNa9purJqX
         E4N7BwrZae0Ywx/FeKj0uBMRG+3CDz4gExSZGdQKS4aGljRd6Us03P9OvH1DN5QrQqSx
         n4/Aa0df5l0K0qgHh2f9SSuY79aqgLndlPxplnWCQvgfnBpuYuISFgFVDt2o+dC7MnqR
         3fMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276210; x=1796881010;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        b=UCStHDKVZW4xC4wAKJzE08qka5e+qDMLMkAbEsEU0UpnG8r8RTG5TlUGJJEF8+iU3V
         P4l7yu2bWOG5SPJEz4cSMMszWkRO+xsivWbCya4fpSnSn/Mqol5xYxhNCdSp0EoUJDha
         wtOyfuzeQlNbl/j2GdZ26dV/vvRV9PhnoluR7BNIc5LFWISNGMTU5d/i+E//iowkPL/y
         0r84cMLDQb/R4eAfHfvmx/Q264k5LQWPL9pyC9gUkYd4B20r1le3TrOz4vAyrQufAbyE
         0/1gf3L7WtJHLK18UvFSgYX4deS/BjZM9J4GPKTYYksRHKDzv0ayKwGTtso6v94NGSWW
         I5jg==
X-Forwarded-Encrypted: i=1; AL+hErE7upfz84AwyGoyfN403XV8TGrHb6Sshlg9/2Nh7dh+pfiXQ0nPNXdf+2kCXe8/IBZoRZnWA5GHh1n/a+GhWB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/LdprgGUxnVOyPPvsq//JMyeRqvmnkh9lppBXP5laqN0/gKne
	GSf0TXcchYnpzso7xt3+fOG0mlTflOvece/ISCoG4M7xGgK4CpTCR/mVcCOW/eTTL+1pGdf0JtJ
	FuUoNxHCjUHuXLU9f/ad4cEEmEJor/dcLZL/NB379Fn5Q/XB0M2JxWg==
X-Gm-Gg: AZFdTZf98PzttrC6LuNk0MgJRbY3nzefuXNED3+Kaf9WZH8rktxCPIVfnWtUssPhWjq
	cr3x8hvhx0K6NfJNU8sUECVq3lyJ2vvui5UVjrSC/M3hiu7GHd+LyoXa5MXk12zNVy/uvAWVY3g
	fBzuNirwpqztU/J0StIZqv5eRIAzFZ+p4usl2lHz9LTcsEkV+8DdIOTA4epw+tn+R5pSL2pcwc8
	fnVhm31DsvzjV0SPR5snsocb9i91PF1VNmeJnE7KVUFazmsf6fJIMnI35dxtTk+GFJPH5211Azd
	7cuZs8+VslEmshdG8JhzVloRsyvzm3fp4+I85t0Xr0Xu/SDq0eXULW5UqM2IkJmcoFMhAmLHSOe
	d6upEZoqKJhT94UNMOjw0OzkwlNGO+vZQK71208PKJfHt7neiSA/TJbRxDiwcHHrsrUMDyqnQPn
	Pr9EPLGd+fhTeJ9aYtNHwMn/0rTeJS2MLDAy8+7/i+w4Yz2RQ7U7qeNGwZRlIPLekHh2Kd
X-Received: by 2002:a05:690e:12c6:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-67df44b9cbemr17601758d50.138.1796276209824; Wed, 02 Dec 2026
 21:36:49 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 21:36:49 -0800
In-Reply-To: <20261110105158.975652-1-wakel@google.com>
References: <20261105030834.3318480-1-wakel@google.com> <20261110105158.975652-1-wakel@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Wake Liu <wakel@google.com>
Date: Wed, 2 Dec 2026 21:36:49 -0800
X-Gm-Features: Aa3M54pxEhfR8UKOVRU5r8g4X80sxNfktKngXJIyQlnZCCnxtA8GCI7X97rW50o
Message-ID: <CAOcRiAHYYtYXE=PD9NMfFdOiD6a8ay71jE1NdJbRV-nyUy6cxQ@mail.gmail.com>
Subject: Re: [PATCH v3] selftests: rtc: Support harness test filtering and arguments
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-rtc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alexandre, Shuah,

Gentle ping on this v3 patch. It carries Alexandre's Acked-by and passed
Sashiko review without issues.

Could this be queued for rtc-next, or taken via the kselftest tree if
preferred?

Thanks,
Wake
