Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376740;
	b=J5ZuQ2ju2WnjoYYE7OZ0j+4PhtXXMXuWrJTqt8E55RexVNHAafNbN1Rd5vVuEa/xQNnZ
	 VmYfTx88IdyZ5FS297OmlIA/uIBSd3wosxKL7gLSF6nc2rjmq70It41wWDnld+JxNrSUQ
	 d02+bAT5iHMnq47Ug3y3W6dthfzXGHZvD6+Cg5/umFporbMZK6aMWLA6BIzXJ41oRVMVP
	 /2v/cweAlppj2F4UTGCnBRfH1Bp58v/mDVRUNjKVy5eSy7NyO+XSiVAy3dYMnwLyRuM2A
	 y67S4yUxhUg9TGuU7nv2bs1s95AKcP7rh5gYI9TQpwrJYafbpbU6IE/gc7nQyPnlj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
	b=idOXJENgVtqnhhcOkqWHVU8X69NxfdKsCNYGf5gUqLXJCC1WE4rmkMv0eQveIMgj9Arx
	 RAQbALQ6IwSkRyp3Q2h4AcrcQPf8orhcQ87oGYtPDKVllrTc9ouaAAvC80WUVA95gMDAr
	 3U0cFJ7CFT3D7twwdkqxigtCNHwg6ztFAekPiLnlywYIAX1787nas7UjlJLJfR8PjLme8
	 2gjz/KkusaLhzSb1ROx3a26BGPvCOl7N+Hf/fT3zs+GCIGpsB6hUatwFTgZmyy01VlAKn
	 flfBe7t1CNib1vhQmcocGIJ6LnFJX36Uyzhje/e4MB94odpUO6zcizv32Y8cEOxhDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5GIxIM5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2334606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2334606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5GIxIM5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so722813f8f.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376738; x=1796981538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
        b=r5GIxIM5xLXkkFCBlkFsz3AgJ+kCYz22P0VrtqE6xiJQlB+NwuiDZotJWSkb1cNVAK
         wpPDYpm3BYN6UKkDwOd0H/242CGct2JsfrI1FssuXTGXoQaPcbQVqwDfLnmqmDhpA8sv
         ugSWXwMUvMpKCBZjEOxYmQAtbas3Z5M6bkM/It3nXaZGlWhVtvzuquWWax1x5WMoWQMK
         Cjh3Tgm9qigvpdZ40LnZsDE87vw7d2xzLSSuXuhB6LSxcL8QskAg8zHnGVvkmW5E/dCI
         lDME4BAytnO8ZZy9M3Jrt9WBYT7e/c5MPxJPCMfT7SDY9O8S6ph/h1cEr/FOuXSSkPFU
         oVaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376738; x=1796981538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZGkpcXdxaupEFzL8Evu2QWcrYDgz1Aw3JSoecvRRbU=;
        b=L8Uf2Fj5tezSAME7CWKWF2ye/yj5CpKDc5SizepFp5+n2MjcHxrAl1wz3gsDMa9to4
         7i5D7iEV4Krr1xVmO8krQPCFi8qjKgOdHN1OayUcaTdgPp9Z5QTUOXJl7TLdc/HE7ms/
         kQWkUYT9T7qtb83XHQG9Sby09dvGbb2sfIj39EXGfsjDVpaXoZ7fsCajS/xy1pd3fcTi
         3eGDDfikBu8xxLbqLqqF7mYtrEf7taVRZHFUrcuHCjPmaz5Bi9u99aMEln5tK+hObZU8
         HU4k2IH7tDNfRznwEYzA35qA8JFyYlfEcvBu6pTNxxr8nqUIV4fsEfQMamgSoHmnpaK7
         dIsw==
X-Forwarded-Encrypted: i=1; AL+hErHmM3ESO1zRZlOVxfwBSDM7faaTcc+0ENDhpFlc9ITkgi6aIRxNIoXw7OdBtBmP+pQkHEeU5DsCnkkrZDjER6g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6njuv86S5y4g/G3zaymYYiTJUsLE/Dml8WmLu4RE7RSVAXLKU
	mnRXJi6pHzNi8Hb1v7jp38El2iNloDR5cZez0GXlD5ExHpPvCZakpzNg
X-Gm-Gg: AZFdTZe34mrMAAO+k1m9LMQmDpolGMZ9PlAyRST68eN769RMqHE1L0Rlj3sLE0k3+Ae
	rWvg72TZjrbIDilBt8sLa03LBPbfpbtcsWgKyOOiUMOx9mbI167aWjhuUtfkPUC9U/2e1ULH2pb
	9H/+sIILRtklveIr1mFq++P5c4srfZJHoFWtPx3XaZ97qT28FS2Td9GhHolDdqpxWnQ3cL2ruJi
	InSczNHK27HOXFXCDH2i01pH75PK5sLD0MLb/Hcw9IV0tZFNjDcwWL3Sf8MintnH934k15PHL8y
	mjT9T03i5nw3wAa2Y3TZqjtjdEit6gxIdd9AbOlnZ+XVpmyqF8Z65Ffqrsc7Gu7ZU37V5JeaKlw
	mUdMMCMdfm7ePv8A06ADBBDZtxrq4+hnbgVWCnhEpt/B6jEHHi9Es0KSAA0mr8h1VsErmFyKJ5R
	AJjskaf1P6ANJL+0XhSUf0Ei/U7DcLucIIdIsnHAoHTKk4rrQR2D2qymiGTdw53MWwGg1dE0XMu
	ea9bFZfoSr5gijXOxsMpdi3P2+BQk9Gm6I609CY2qwQrU2Q4QAXYvMpcoAkMlAueYw0mmxStKta
	WkTf8Rc16OSEls349yF72stn3uN7d6tOwgWHrW8hP71+6UJYITHZTchcSomO1vEtRMWROMXDDF5
	4
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr2626765f8f.47.1796376738036;
        Fri, 04 Dec 2026 01:32:18 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm4656214f8f.12.2026.12.04.01.32.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:32:17 -0800 (PST)
Message-ID: <7ef2d75c-defc-4714-97a9-83838b4c4f09@gmail.com>
Date: Fri, 4 Dec 2026 10:32:16 +0100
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
Subject: Re: [PATCH v2 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
> mremap() does.
> 
> A THP is the exception. move_pages_huge_pmd() creates the destination PMD
> from scratch and does not mark it soft-dirty, so soft-dirty trackers such
> as CRIU miss the move.
> 
> Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
> mremap() does for PMDs.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
