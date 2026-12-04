Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356923;
	b=Jy5KrO26jQ4LsKnw4XCsI+U0t0U9wl1mqZrCjeIUFdEewpDVkFmqH03ytWbmFdaLIis6
	 NxcCLcLDDR3f8PQoO4AlGe165uvhzLmgywFKjOC3KaZVGhgollOB524ygeZ4l4S5jWEYk
	 Kp8Iltzvt9EYQ46MFZ1ZtIh685pC/+mSVWt1i41g9ol3yVk/PgYoo+oQQ4Q4id6z8AuDe
	 +uaVSXVhXM4k63xoxw2L08eQq02uZv2Dkx1ODO2edqCLB2HI297JI+9+KN42N26OPlfvR
	 wPxD8iTNMo2vW4jNINNhJnNYPoZOHkKQlGxHN5lz0Dl4VMpPUZwgMO9k7dLWIENVuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
	b=p5+enlYIVPte3eUodtufUO2PC0TJTxdPCT92XCqdwSzELryC/doKa751bqByHWgg2rd9
	 3wH+RX6MK5Yp5mef9J52t9yuGrQE2jmtf3DJu6gC00cQ/osf+a59wqFtwevkWVXYKkXpN
	 CZdU1XwM1OucjiiaWk0FVtpXg6Bz5Nsur99nCqXi6DBGBJdGIMm5USoJoQ/OmxVHOkqjz
	 WvNVDaGCTqmE0rOjE0ea+PBCWtxtbqeij2BhNRYqkYybwZdqPSBuFvd5MbXcqNyAj1UiQ
	 Ogk1zjOrWJR9uBKI6OVU//HnadVGgPF5sk09c9k6H+FDzDaodnZgYjwJI6buAcdgHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EEE606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 04:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so349874a91.3
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 20:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356922; x=1796961722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=0q5dp3bj7kFe60IqDIeRDNGon7prEL+XSEAc0fF2QHY/1rGmKCtWtySS8km+1JHJ71
         HHuKWq2e/rHBFPfrEX4h8MaVscPrEtZXna8qzbFF5lCdjEo9kh2gGufE4mVzr+XWAW+1
         VaOb1PyFDArFQD5bEJU0nUdEeZr+h887KkaCLiVyUs8sXIwIVMH15Ojid4SPjSvQOQk1
         AYv2TokZGw7hrbjCTMYKrnBaGt3JX5tpB2MFCayxi6+JAY9BE/ABWx5pxUB2o4lCl6Ti
         Fgco3E8YBVIK6OtqcMH/5Tq+HkAd085sNr+UZtNA3HfO6x/rJB7tWyOaI64c85cvJJWm
         X1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356922; x=1796961722;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=gpq7xOPoELPpLgH3Yk1u2ZjR+ngi/s3uiTnV8q5WB3fvvo5b7LAfgzjoZbLqHgibcH
         ZYIf4XEv0j6M8qzUwgubf81SHg5KqzqVOyiFaTvM6QptXelJEU3VOcV66t20FLg7yqUA
         It8dvXnuigkmpoolvbQ0z9zR/pbmzGvqCkSOtzNgcB/So+cdIwjoE251FIUjPI3n9tK5
         ic8Y6EQYbA13pCePe388Jjz0xSsB+7TgQOfU1DfP5qwWmRtiLYu4Vih7TxiL8a5tHztt
         4VL+BnIkNCoorRoxOlfJjNFjPbKLufyU7bbuOilIOrUjSUZDPGzf9N3uJ16xXfsi7aWX
         uAkw==
X-Forwarded-Encrypted: i=1; AL+hErHQxCfMgp+8jIQm5C2yOMa4/0bGwfsaz03tYKLgYd/nq8uDyAZXgGN57Dyc++gnrKdXvAKVh1UbM/+T6iEcrYs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TsB6ExFE/ld5oD7OtsXo8YW+iap/wJhcz8d61cwNJmxFf7bYg
	lZbjFRcxf+qKXplB3n6dRTUxqz7NmTAuGyKMJX14sHmJfYaFuP6tFHq3
X-Gm-Gg: AZFdTZdhFjRPQGyvG5iw2miz0qdDKvS6DWzj0kCU3Z/HpVUvNtKeBDY3/AFLsMha6ue
	4ifdDVW3ZuRoenashIzmRNbds3UZwh66rMI2v2yNRYAMityo0128K/DRYLQM60WHSNTv5ta6kvk
	Iij1o7KsnZb1njdpPk/wOVU2zaSj0NVgwcO9qcSYz1FUNTm5/7s5p1Za9OIYxEnPcREpmLAw2m9
	zZUwTSEsGyWgPBK0ia/vl6nWCAeDSId8SzQg1II9E8R6n+EZRPeHHjg3mskkWxcKqmzwSG/Z6XS
	9Iv96Ftq5Z7rCRltQ0THml4hYuiZ1g8Q/JrR42+AEo5orucudG3LYsYgXZBTsGu3eRn3nrnqDI2
	HxTtVld+9DmJ/9BUHGP57IUW9mjjTcTkwVMPBcIMufNqAhEhGWeHwR7GiBWNZk9pa8P28bzabKf
	p20aBEJA6A+WOg4y2jXXgkKuYIJ3Ol+vd8/eypFcNglZmR0gWRou0SMTgyBKleOpCoEeyLnsls4
	lleo8QjjFJF3U1ZH06KOqSbMd7+FWPE3/FqBLepKNCdI0l6dA3X5Mun8cIc4l14hVdrpnLhbisp
	RBWH5iZ3sg/jvi6SjmECIgwBAhzL6JHZV3RSTzSHgM0N3Zemo5ND1Cn6wwBMegm1GX1dftyiGqo
	wi46tbgCO9VT1QgQ65ToWB5D4h4rhPDkFhQ==
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr687212a91.34.1796356921571;
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm6994057a91.14.2026.12.03.20.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:02:00 +0000
Message-Id: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu"
 <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Ian Rogers" <irogers@google.com>,
 "Adrian Hunter" <adrian.hunter@intel.com>, "James Clark"
 <james.clark@linaro.org>, "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski"
 <matt@bobrowski.net>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-perf-users@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Leon Hwang" <leon.hwang@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev> <20261202153739.57959-2-leon.hwang@linux.dev> <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com> <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
> **errmsg' to the perf attach helper, so it can return a static error
> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
> errmsg was set.

It won't help.
