Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278844;
	b=XA8RCIrYySrVAkA/CsXMztohMa2NJHw1la9JmWGXHEulMoIJupNfOT2S7nCkbHTfkzj/
	 kZRvKGXd6IkrZBDJNMfxCoBDDkICzMWSpcFrTv2WyM9ZOZcDzl2Q0nY7/IL9J+FFLGYi3
	 jAr7IH2SYpOE1ceqhGMtxna0cRl8wDEFrWTFHj0Nn4K4HkNBBqYncZXhBduo78vyh+ekI
	 IlRG/QNuw4JbjAEK1K65HGLoxmooGir1I1qn09Qj9oEy/XtvySFWNaYYzlZwFWTOewN/U
	 0WC5+7nnHA3MkrP4XWwqYhFzX81DLlgUKO7Ozp6wV0rDGAeBdClRN3dX3/zJdCvj/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278844;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4wM4SClIHtRioKm8aRF/rpvJgqupcVShASdGT30ym5I=;
	b=XCeh5g9L8C7P4HTbzWof8IpMUC6WXieHFs3GkgtyEHNJ4CB7zYiqJW7Ud+KoxGeEcjPp
	 XiLc9u3dMskAJc+9E1gjKwnT7pAHzBwDKG/8XI9OLWefzM9IGc8SD1EV5KGwp952O55f1
	 MzAWYGzMCJwlByHpb297AQpIW+rh5VZnoJuTUCCe3adBd1XAQGo929Fu8ViougfNN7+ZU
	 3zGFLCl2OHUuGnyiC2GE8D/GFYWehY3ev1bcQsh3IT5NW6pq1MbA3NGDhymnW9/fBnbnp
	 YPYBFpGCAyQxOqANgfWjYcFMSl9SqoWz0/JqoUAK+MQPgfp1ZY6iwt+VW1tUPtcEHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KfyMsDmB;
	arc=none smtp.remote-ip=95.215.58.62
Received: from mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E25606A32D
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 06:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KfyMsDmB
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Rld9UQfaFJS2TJYnzqybubmeKX+fAVWxWk56tCokxCY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796278841; v=1; x=1796883641;
 b=KfyMsDmBmvc2XCInzegKDw2c2mXXDrcJO2Y3K91Gyh6PTn/2Eqgt4r9G0CkFGZ4RwDrFgBeD
 rsUlxzMY1XL/F1JDx7z4R5aQJ5EBxzBzc9vahAenQfxkxwYNJJHzADo++jHMsaf8dijD424ZtPg
 STbcPCDw8EEPvqtFlGYO4wM0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a837095c53da95cd;
	Thu, 03 Dec 2026 06:20:33 +0000
X-Mizu-Trace-ID: a837095c53da95cd
X-Migadu-Flow: FLOW_OUT
Message-ID: <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
Date: Thu, 3 Dec 2026 14:20:22 +0800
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
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261202153739.57959-1-leon.hwang@linux.dev>
 <20261202153739.57959-2-leon.hwang@linux.dev>
 <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 3/12/26 09:40, Alexei Starovoitov wrote:
> On Wed Dec 2, 2026 at 3:37 PM UTC, Leon Hwang wrote:
[...]
>> diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
>> index dff8a209875c..0fe900813581 100644
>> --- a/include/linux/trace_events.h
>> +++ b/include/linux/trace_events.h
>> @@ -781,7 +781,8 @@ trace_trigger_soft_disabled(struct trace_event_file *file)
>>  #ifdef CONFIG_BPF_EVENTS
>>  unsigned int trace_call_bpf(struct trace_event_call *call, void *ctx);
>>  unsigned int trace_call_bpf_faultable(struct trace_event_call *call, void *ctx);
>> -int perf_event_attach_bpf_prog(struct perf_event *event, struct bpf_prog *prog, u64 bpf_cookie);
>> +int perf_event_attach_bpf_prog(struct perf_event *event, struct bpf_prog *prog, u64 bpf_cookie,
>> +			       struct bpf_verifier_log *log);
> 
> This is not landable.
> Don't you remember how netdev folks objected to such thing?
> Same story here.
> 
Got it.

Perf has no equivalent of netlink extack. I'd like to pass a 'const char
**errmsg' to the perf attach helper, so it can return a static error
msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
errmsg was set.

Thanks,
Leon

