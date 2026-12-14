Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242938;
	b=vna+ns8dOtb6mdllBEcazqnvVxE21mC3foihk8FR5Cyu7Vn+8j0gMXTR7QzeaDctK2ji
	 TBQAwV4/ODPvjqzG/D8zTh5ITSEia5tIahQ/P5vYtSUzfz28aHyvppX9HizDoviZXE4O5
	 LF1UISQRLyv50pdXEm9xpM/tpxwzJB3sAUw+rk2t21VWEuo6LWgo32frIC3iJBf7EAnzn
	 E8lWL3ceig7cuudu2Y9c+g28WKUlke5hK9b1+SQgWkgDZ31zVOPpZYFOHFw/jx3woP84R
	 ZU6nd5UNFqmcgqtFkm71XIYF8Jkdm581lDbUiZff/GvtL4Si6nW6JQCNgTZTdhtDPLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
	b=PjfBqAIn5/0WuEUk0J203xwflBIRIfLde//lBpND7p/uyzfjgO69RA+OoS7bJi3ZkmVo
	 Smkd9BDONDXIHJ4wFFGshEalQIYndVrB8+xM2OcqhvcfveqV6ioa9njJeX23NgHqFJVo2
	 uzgw23WzQHMZMiLipefUEOM0o2P5m/pwjvKH1Sjp01qT0CkckHsYYIiPIblhmZJT9j+eV
	 K0PUWLPfpK9Q689IYDqz0GLFbVwrNRFfkBC8cfpq9q3Jtc9DimhG9+vOfbhd07X2d1/7x
	 ccYEQ9lUukIEhtslBdl1G723Gia+Tx5cZFJPDr8PnHk8gtEU6RkVBkkZ7NmbUCDRgnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moVCDirF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ACB606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ACB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moVCDirF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2243625f8f.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 02:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242936; x=1797847736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
        b=moVCDirFx/md1t6KbWiTlVfMAv1+qxHoQRswN3s7Yze4p1J99UWYw5UrYsTdopbER6
         VCA3u5UQnoqPT5JgbYHqv6UbYKYEe1CmKQ6EUqCtI1EN8e/nYno9RndJp32ZTRKQm8AZ
         nrP+UKLqctVeEMhn5g0K1/QxCtidKZ0UpPa3782ni1d3/qx5C4jA9+HQ0VHqpycyATR2
         AOQbcryyRP+2t8x+cu5ruagGCq9vLU3CEaF0Y8/zzutCv0VLDHlG/vYbg0YVj4USOmKq
         /EsAZFM1qtI/9qPHhgoM5HVlVVmyGks5J3n+ou0O6PPMi8V6bc1udYgDYGBO36pW23sa
         MBHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242936; x=1797847736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
        b=XGPt9pSlTS4J4fhTCQ6xarCgOIDZJ2TTJrfjA7vtiFRkXyWBAD/x9OA53zH6SrZKWv
         sYdf0G9ehzZbtp9JUQBVllc4X152cCqyk6aa5OM33X7lzAi8cYEZfct9czY3333pdFPC
         cOvpTupaDhePKO8loR4F/GHFP6vFNjK+sXLEt00Jm2+HHlWj6wC5zroVIDkmFXXhA7CZ
         yQCvEaUNq/75GjFfayMaaaUKJhK7tFaCwIPmgN98B+3FhrByY7j5J6B4P+CMUEeRreDl
         bAqWoKefBYrOQjewUqyZhzYwgdbud9bKjftThvylcjoTGtOiMRIC8zg9Ektg0tRXr/VM
         cMJQ==
X-Forwarded-Encrypted: i=1; AL+hErGA4NPo35JFdL4/ZFQY9W08Y0li1sBftizOhp8cSvJbIaSO3k5kyySxA7gHz3FSrZbj4I+dK5Zwlgzfam+OgdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwwa1dYBQi2LHb/HxCWyj9Cj5I86DGczrzXlWV3NIA+nGTpGM4
	QK5ihod4ycX9lhLybywghC4HISUucMgbiiQODn7OS3i8j40zWR0HeYoI
X-Gm-Gg: AZFdTZcSv0kU6P6JmrpIMmw0PW2EiHM4FR7RUQxbtq6XuIXh55zR4MlWRKmAyiLtmFB
	bv3TF91qGynyVUBytGtiTrv7xTuZXGHqoER+++nq6quIv9Vdq2Ed9U9u5v31lFy5pVyoZjq9kr6
	qBue9E+f9YsJ7FwDKIer3oqRpv5wekIepNppJBSjo6ERgHY9DNjl/I/ev+JtewBQUhyv8SASMHj
	90oTLQp1e+POH90yjgsxAcXN4AROGchhC2NbPI/rUA0QwmOQYIUkrN38voR9998B+BEDxKVk936
	uC7ZwxhXOiAo858PfrBf77b7DxS4od7DEckeFKnLiC2jQsQ/lLbINif9R3Rh0SvoPAM7dvI5cbI
	UNGEuC84eUNfCYrcNWkEBWzfc1MyPUJbeGZQYlKz/uYG0MGEwZqmVwEQY6WhGBzrOFfIJERgewU
	qwJZNKCdbKDouRpqvjKFd56JonrHF13K9F51tRDoLwDTxBgHJ5pPwbaZ4mQ3A+tiVe/FNR956Io
	WdY4lAkw0U4KolLOu32OwU207qdhFdKu79kt274xXjZDMbx/2pnrK6Gb3hrIcz4yfB39EJBSl3X
	B9iVc+yjLRNldQjA0QH34mXiU2Sxq33Qn7sp4Nve5izC2gQXYBiqrLX0
X-Received: by 2002:a05:6000:2585:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4e4e3405bf8mr10826376f8f.5.1797242935694;
        Mon, 14 Dec 2026 02:08:55 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm9142629f8f.12.2026.12.14.02.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:08:55 -0800 (PST)
Message-ID: <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
Date: Mon, 14 Dec 2026 11:08:53 +0100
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
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
To: ackerleytng@google.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>,
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>,
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>,
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, Josef Bacik
 <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kaitao Cheng <kaitao.cheng@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>, Lance Yang
 <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>,
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>,
 Zhao Li <enderaoelyther@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:56 AM, Ackerley Tng via B4 Relay wrote:
> From: Ackerley Tng <ackerleytng@google.com>
> 
> When an unreserved shared mapping allocates a hugepage using a subpool
> minimum reservation and then fails before instantiating the page, the
> error path removes the reservation map entry while leaving the
> restore-reserve flag set on the folio. Freeing the folio then
> increments the global reservation count without returning the page to
> the subpool, draining subpool minimum reserves and leaking subpool
> usage and global reservations that survive unmount.

if I'm not wrong, with the flag set the entry stays in the reserve map,
and truncation gives it back to the subpool, so nothing survives unmount.

[snip]

> +	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
> +	for (i = 0; i < nr_rollbacks; i++) {
> +		uffd_copy.dst = (unsigned long)addr;

all the copies hit the same index, so the floor never drains and
min_only passes even without David's fix.

maybe use a different index each time, min_hpages + 1 of them?

-- 
cheers,
jose a. p-a
