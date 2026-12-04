Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376674;
	b=LExPhqaUOcdhf00LzX6SPSH+HWvqXCG4hxZ72D/M+iC9ALOr8nZIrhpLmeRzX8adQirF
	 UnypxSnveHxKQwD1zJGPUc7BydZuUt25tfCXIS4VA/FcqXJri7Onk/I/kG+XkhGMxhVcr
	 XuhVWlebuu0/kmEmAdYX2Bw8/i71LDFQ2AEjUaNkjZ/tyfvDsoRpisCih883tackdDDtx
	 zTB1lP//eHHUuqDFbji/ykiniWC/9RrCAjl9EiXBMJUMdtWGOBxH9LdUdbQWN/bZi8j/D
	 7iqCsJPeseq+nFFVd7807Jr9X1nMR4vI96qg2syRAVYS3CwcK30KJx8LMlAX39HjzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
	b=tn5VN2+KvPZzvU+nLdOYrZC+0FU0v/q5PGIqAfB4uslrQb30VotPtWSDn+cKubCJ5kzN
	 9exoJtkIBSew55Ml3BKpq9AwhwqqbjQPo2ae9PN3klXehqScYoBEO53LtISlO8U8IlqkR
	 uwd4CmOW15n82HhLw+jEY+8PZ9C7QmoGvPqfHgEx4BEr7On/+EDgs5LAfYUEVhKLElRrO
	 bIGWFfA59UMJSGAPoJgqoAOwhV9wzXFl44Ufv0q9JmjrwfweFBsB/89JWKiumJN/2ydAi
	 qRzq/jxGcSxaHceSyTt3kGAPwxdoR59/gheaTf+fWovpyvNNS2+RtmWHp2oNL05uyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G18CRXzR;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3C0606A681
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3C0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G18CRXzR
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6011815e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376672; x=1796981472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
        b=G18CRXzRjspRDc0jzMWku4Ii8v8P67AR1qa+HQgSvI03FLDCtQAqWsffx6wbi0rpgL
         yFXkqRKT0U+ysEOMbG2KTlnV7uxhMc7i6uKtAcFGacJr24sv1K9LS04B1Rn50DA3jIVn
         hx4Hy26raBy+8ikQlc9uMm2WnR3+0szlyL1Cy5t8d7dQFWCSmKQ3x4ByorPqi4GTXGmU
         MoJtsguqpy1aEaCkGbQiIJ+MgkZtmyUqlbnOEuzP6dhKQbIwpgf0m1h2fa2kyeU5zxeQ
         LzVZhYp6VGLJcZi8JnPEBdLIw5/CcAjwYmSh9H+tajTuY0D4qShV49L392MUO9lsvejK
         ytxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376672; x=1796981472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+uSS/n/7AbpFxPG5N3PjXyy1q0MXeWQWlS/rDwC/pY=;
        b=vg5YNS5k0woAQHCqjUhMTAJfe7KbhMOHsViE9tbwyVBc7xpEvINKX4js8OCCVKAGhY
         z8OWG/5hrEil6/hYESLeUpMbepwxvB4n/V2NRuiD7J1GzJYMdX6ClsZ2N1nHN437TcYU
         JOdP1iERnxLT+HUvR0lgJNhSSccBHLnuw7F1pHCBou9AW7Xw9jLRnMGflbQkaCKT//35
         /4M6R8zLH7OAaulO3x85UNw9QfWmH8qjvZDbiXGtp0aL18nnZUBd+I9JQoX9M7CX2fwu
         77Wg3yc0e7uYtWsdP5LbF+owyQOcctLbjPZc8qphoirkG1BMz6Fw7dQ+2xEq9OjYxsqn
         f3Aw==
X-Forwarded-Encrypted: i=1; AL+hErExnqTkKgwspj1NdDBTr24/MOs01sXkfZl5gNsH4SuPDe9OfSmTTTihy+Cs96Xwyb02b5mCqeoP4ksLi2j4NvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o9sFd8as15kt6nB8fPkCORq9jKbgTVCu+QhjFSy4acB88IRrj
	1rg5MoI/dAeV74Ak3aq31/OYYWXb1ybyDLKC0ngVkbpAV3MCDuyzU6n3
X-Gm-Gg: AZFdTZd6nqoUt0RHZcrLnryrzUxSXYS0A3ZuvPrcttXzxNYzvEKN6bws7N+iSjKKBTA
	ODVo/2qzEUoJRkZ97oMuwQUYKIEjr9L9Byk0tpeE1AzF8rsABI9t4lZAoDc5/cZFV4u5lpbFH9b
	hJmUSl5h5MQsfODb2L4KZZAetayu/wIByFpNpqsPokkBVIyDmA5vqqLCeg3buNgDXX5X9w862LW
	1N+LfH+9Z6Sr02X5eVTzetoAGo+5S6amUHdcr9qa/qIg6XYSgdDhCHhfVURI2ouHWV+DwDdXI0U
	kxHJJnA7+5+ReJqsb+NQVpkwO1DTqa2KATMFe8fXOfkha7kSDxiIS+RnCmkfbfPfJtGf/0EFnIg
	9l8oczyWho0stTKJt4jk3jOJAIZ0dojiXHuA4oy1mVcgSEx1MHScAdpWfwLBedwjX8YhKDTVtmh
	tdMcPau/aPHvvKqhYVM8tXZb0ex7ICMVGBhLWBRYmlqRCGKZRd6Xj11EEF55WlFrEchhwcmugQS
	01R+0t5BVF84dUDmJyEABeYZGp+gtZdwPAa5w2gVXtIiMfBO6BKpobjJpIzZA8jOiSaj4Zc/gqe
	JcKOQQ+15ftMfQyTvSGQjJow893TFp7DV7cWm1Kyv4HwTCP22sHe9rI=
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr23786325e9.25.1796376672195;
        Fri, 04 Dec 2026 01:31:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm135537725e9.1.2026.12.04.01.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:31:11 -0800 (PST)
Message-ID: <f29dc862-c902-4da2-a2b0-34c7b51f3b1c@gmail.com>
Date: Fri, 4 Dec 2026 10:31:10 +0100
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
Subject: Re: [PATCH v2 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
 soft-dirty
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
> present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
> PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
> the move.
> 
> It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
> marked soft-dirty.
> 
> Mark the moved zero page PTE soft-dirty as well.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
