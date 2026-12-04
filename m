Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364299;
	b=DeUgcykD6UQLJDOwZnS982iQjhH0K9Qi+QjHlrWEvmoFlzDAWkqtdksVTuYiopHj/T9A
	 YPBwnYf5LHK4X9lztKFO9Br/6MCmUHQzt26+ct371b2P23qGrjZ1+JhOu6R8hXA1+cqRr
	 asgu5yScI4VgUzldKZ+0tl8A+45kltktRaXtfDH2RbiXNbg1NbyJ8BMKZWpho8I9kFlQw
	 KIY5AwB9HqLxwkvLspEriXRjQdJQ7VYHn5xqfkQzKDpSAvzJG5xewrJ5w9uepbXkx/NHZ
	 hl2aHwN5KR2RxM9V/+7r4RxgeWI6tX28COlQntHiPGUhbDfjtXggWjV7PyEqDwqNyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364299;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JtCoZmC8j/xhfLFgEGGH1BZ2wf0CsVTSFKzjXJhBdJU=;
	b=PvdxRteVfqUzDTVr37SOfNsYqTkqyQpvZINTomzY44HCvUfGD1x4N9SLG0rt8CizrodU
	 kaUp+v5LUe8S9ofuJ41duBvC6Rl+VoRNKPxS69nekLdZrl3QbzJjvy9lim2PSc4u0o9VH
	 EvJaTT/d68R3cB9P6jKfq3CTUzv5i0ONrSf+Wj2XieizQl9YRcJoUiWxSN1GaovwpGHp+
	 RrBmbeiFIuKIu+GHcjzwb1AcgR74vtTThw1ceBADW1AGCLgA/6iVvQ9rJlaWu+2gFIQfS
	 +Gj+V1sGdhjtsPjD4saAe0BfVgAId2vOwtO2uD2w31R0Tdx30OeP7p8Hd3y7t4sYjuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr;
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A7B606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 06:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CMXgoKqhlpdZnJPwOlhpMDvnI5eRYt01MYWt1a3cMA4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364296; v=1; x=1796969096;
 b=u2PKh3GrG5rQZ3qz22rHOPk17eW9D2We9EuFnCg7x2FyPW7SCObcEAjV5ZzzAHMlMfxXuW6I
 ue8VJts/mOC2hbhn4MZ+twD8yxFWjG9jZ9v9gTeCTr4K2/fUHhKdGfBUDK8D3hRDPl5qJKvvWbG
 tOXogtRgKW1Lsttm/WOJaUx8=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1ee98b970c043b50;
	Fri, 04 Dec 2026 06:04:55 +0000
X-Mizu-Trace-ID: 1ee98b970c043b50
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b01fed6-7b6b-42fc-af9e-8f49cc5c5ea0@linux.dev>
Date: Fri, 4 Dec 2026 14:04:44 +0800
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
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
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
 <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
 <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 12:02, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
>> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
>> **errmsg' to the perf attach helper, so it can return a static error
>> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
>> errmsg was set.
> 
> It won't help.

Okay, let me drop the change in kernel/events/core.c.

Thanks,
Leon

