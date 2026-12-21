Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849440;
	b=lplTPnPju8AAstoNcptErBKkm6ekWj6G4XUa2Bc+pJbgRO/v9GBlgUQe/u0NP9YUD9Cn
	 w4GpulTuY+afMvkYuggw0CNegKR7hP5WD4gmimMucgcnWgFgN/Px0vemVhVJhZfX8XPM+
	 e84RbzvYf8VrtiIcqte71d8bwLP4cdrxEnNKbADMmvC016xrHdKniY0WR0DqpGcAYJ2oJ
	 YzQFIAEEyDf6VpcTw0crmiWDR7l8h1a2Zf9kJWgq3pzvjY1Z2ZMrs6B5q9wg8bVy/W5Q+
	 CFkhAOLPc5PxLqVTazqZ+M4PDoF5jrqqTfQzzjJpG18d31CorbmMpAgiRkRVJyipLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TD4UfvTtNtMMGNLwJjCfpRWJu4maUg/p4GcJSU0YUpw=;
	b=2D62kyXmoZ6owaIBV+Y63Lf7mHJx1ea8ZBoH+y6oJ3w/tEJio/42VIKvU6BqZ47Ji71Y
	 EH9xXKhw7ULkfeD7BKUZ3Pu6bOXFUc6+dwtuEXDGj9FzLNz/rBpp8OW3R8y8X2+enHF3G
	 U8EcJBXLCyEcbDQ2mMudVjsb4bbhYdab2L6uvfr/7wqeOVzGvK/N5jbgwh1jPSAX/zRxt
	 cyVA1tb2QWHR+NeFV3EKZP7N9y8NQn4kQwAdEIkPUKoyyqycFRQWcnSZtQ13AZgw6rwl5
	 EVaJf9EdPK0MYeeinTYaEgrKQSmYbdwH96CI2YOQFQw0wmfECmde5/m4cDeDhQQ/C5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgnOFw3v;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1611606A332
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 10:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1611606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgnOFw3v
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad5f20016so2752377eaf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 02:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797849439; x=1798454239; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TD4UfvTtNtMMGNLwJjCfpRWJu4maUg/p4GcJSU0YUpw=;
        b=bgnOFw3vlj1if7qmfU6hxT0wBmoRmUppow4yBDG/uRcLOIiqrhcbe+ScbqJCZHPkiB
         bR45SyykSNNe7095krbaCqVBeydD94+pntn3XVve3fsrHoIqYEuAWAymr3h/W5yY0fqk
         yoCKMMq6sBteVZ6MxhqewTaoz1TTe6NGVxGqvf/ti/Iz/2MIMz8HB98HIbkyT9JswUEu
         SSIuBi3sc/l9DGruRv48WwMFIzJSVnikBaMRBXhJEX5/BjpuUz+jdT5SmUHk2wuyLNQn
         xJP1QhIYYgCNCR0IrEQJ8jfroeYXccOxSBinbjNGPImLFt6HkblYaiP+Krgj9ruhSWlh
         RM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849439; x=1798454239;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TD4UfvTtNtMMGNLwJjCfpRWJu4maUg/p4GcJSU0YUpw=;
        b=kOljDgknZ6ZJF3/Cf85IqNMZvk9ljj8fRhMci71SmjMMHRJRTvugGZ7T6XgQ7ukZd0
         78eMlRg2sd/HAO8LdV2UgnTv4KbqqDLnSK72L/B8ov0japK3adxxpVk3dwpF1pURRZiP
         /ARFmMBV+Racgr99BQ3V2qU44KKK68mP2fk6FeQwlldyolhtndRUecy26EdQFJpJxGHl
         xMvm5Oewb9cLChYGimu3HFt8f16ZgrpzZ6bt6DnCtJNmTYFWVFNzstDZFYy/WfDN7xiv
         W4oC8uf8UqN1YNvminJx5KQqUggshpcyMuB4nMO0YvIu1dCnkofgbIvrmsZhPngIRKs1
         LL3w==
X-Forwarded-Encrypted: i=1; AL+hErHhDOW4Lcd7NmSxhjp/XcNsdEAMWUyvwlQk/vd18s0VySYhr//kSb22dwQn/XtwLXM6x8HAGgjYTPxPOfLa5AI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHajw1pQAJx2ToHnybico3Py/ENePT1e4bQqlemfWRULhnPZrCf
	9Vv2NKx1SMna/W92N67Q+8BduuNkduWnP7qaXW4Tpj6yIWkHHNDsET0jawDquJ9wJXhhiQ==
X-Gm-Gg: AZFdTZffGp9X7Hq6a/S7WSqR206IZzfwtnjURiugHhAWhus7YUZgECBkIl5aovYnl/M
	lI2nD4Y5oGLm5OfxKl94L+l6hS9/4cS+CTKXQ8lUiZIpkAmOHL3U7Exa0NbvMkS9B1lVM/p8yDg
	X6IGDvarkSbNgwtx/g6+HEcV2QSd5EtOlMYS81SplCx2TrXSm3Hsgz/YjsM8/pwywDDbQAVUwyp
	8l+ya9LRnfQ/AbShbVVnv7QivSnvLw9IuX15VQgXMi7GVXWoWdzyuVoqHtihIojdrrefTdIuulu
	WXcQGpxHccWuZITipJgL/c0rX2Z0SSUjRglcufkHD2fMDAuWwWC2Q3Sy6vZXqGNNqZwAY6tITT/
	oBsO2nQ4ddq7ak6DKYcWtZTqw+NtLFX6BBBMXDzV2tfBOt2nLEPD0r4VUFwY6DbcKpS6anDek9b
	qTjqpzTr8Q5w2G0Rqd4M1mfb+k5az+MjurmyaU6zyqrpr+4+Uf7jpMO1lgjf44oEN5hCPcTs00F
	rgKX+Hi9DqngascUkdmPjWq1hIelaRWHjyGMrO9S///Se7bvQTz1SDbKTRImjAg44Nta67JlLGT
	3aD0ZzGz/e2pYVvo0RvupHGj7CXeNqnPFg2O+wj9IKX49qetd09S+OOT8MvGEyUq58xx78vb6QQ
	vSds8Bd5WDKnwyGkORL8JUfxQXqJV4MbdrXKwjz1xB8a+m8Sbp79mNwZuH9Cv8MaRjJB5wu+gjW
	avczN7kVT7dVbcYrI=
X-Received: by 2002:a05:6820:2d05:b0:727:f320:2109 with SMTP id 006d021491bc7-72ec99b9b52mr4935351eaf.15.1797849438687;
        Mon, 21 Dec 2026 02:37:18 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6b8164fcsm5083548eaf.13.2026.12.21.02.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:37:18 -0800 (PST)
Date: Mon, 21 Dec 2026 11:37:10 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Ferry Meng <mengferry@linux.alibaba.com>
Cc: Shuah Khan <shuah@kernel.org>, linux-block@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: ublk: fix kublk crash on a missing option
 argument
Message-ID: <aykBVh5icQFRN6H_@fedora-laptop>
References: <20261221080816.43599-1-mengferry@linux.alibaba.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221080816.43599-1-mengferry@linux.alibaba.com>

On Mon, Dec 21, 2026 at 04:08:16PM +0800, Ferry Meng wrote:
> Check optind before dereferencing argv[optind]. Report only the
> offending option to avoid passing a NULL pointer to fprintf().

The fix looks good, and the ublk selftests pass with it.

While you are at it, two more problems are in the same code, both from
the same commit. Could you fix them all?

1) An unknown option followed by a value is accepted silently:

	kublk add -t null --queus 4

returns 0 and creates a device with two queues. main() saves the pair
as target option, but nothing checks it: null and loop have no
->parse_cmd_line(), and the stripe and fault_inject parsers ignore
unknown names. I'd suggest to:

- fail in main() if the target has no ->parse_cmd_line() and
  tgt_argc > 1

- add a '?' case to ublk_stripe_cmd_line() and
  ublk_fault_inject_cmd_line() which exits with failure

2) '--opt=value' eats the next argument:

	kublk add -t stripe --chunk_size=4096 file1 file2

The '?' case always takes argv[optind] as the value, so file1 is
dropped. If argv[optind - 1] contains '=', it can be stored alone
without consuming the next argument; getopt_long() in the target
parser handles that form already.

Please run the whole ublk selftests with 1), since a test passing a
stray option would start to fail.

Thanks,
Ming

-- 
Ming
