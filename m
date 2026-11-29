Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.242.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943882;
	b=ADBiCqfVbB1UH43uYodWP9r3U46e9uXM9cVb1eFbvjpMiKlAfgLcWdAZL5NsyA1PVJ9l
	 PEHuWPR+kb/ebNOTtHzjapmg0sSS0WzHYugLv/tN69d/Nm41An8bB+8Pag5cXF7bYZU8M
	 81RYmsiC68p184nBL6gBgnDzgvaavz47flK/JN+x4kH8hco6yf5Jg+5+Y3qdb7uaT+9wq
	 QSPbWdDtBkuqKvdeXWTN44LM+VFwVDFdnHWpRPtmlMJwGzJRtfy1DkMto498nAGBNSpGi
	 +Lw2tUwifAvIv0fmXUWDvP3BuOqKBwSQO8jb6+wAviQU75JIeveETB5YOFFzj5b0/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943882;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=N9P0WL+12GI8YbyvQ95TotGMLrWFVzhUdy0mIjyKVRk=;
	b=CaA3uFFWMtYDTbYy6jeuYEzZWGqL+aeYYr/uGC8HakfqDk426uoX9i3SFNERzGLDLxII
	 ubk1TYVHjCOnP4YIp5RCCu8lELYJcEhHXGUsv1uutJKLXtyiVkGYyn5i/reDDfeyk+T8i
	 a+UceONX5sE/I9Ll3N/aNxLOnTq2E6UzbLQXiQHlvBsaAY0v9otkrSSC5isDsDmh31kal
	 9fHIQ1EyCZuHVJG5BIEJoKW30Wr6qodORyQuR97kzA5aARyI/mDF336smYfIn2pKJEe+p
	 sqH76tZQBYZmiEJOga7tVShOJdiXgZA3ur/IfqsTpU6hKQmk9P23r0Saf8spxl/1ClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=davidgow.net;
	spf=pass smtp.mailfrom=davidgow.net;
	dkim=pass header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=X1+NrQf9;
	dkim=pass header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=oa8b9nAr;
	arc=none smtp.remote-ip=203.29.242.92
Received: from sphereful.davidgow.net (sphereful.davidgow.net [203.29.242.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467DB606A31C;
	Sun, 29 Nov 2026 09:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467DB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=davidgow.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=davidgow.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=X1+NrQf9;
	dkim=pass (4096-bit key) header.d=davidgow.net header.i=@davidgow.net header.a=rsa-sha256 header.s=201606 header.b=oa8b9nAr
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=davidgow.net;
	s=201606; t=1795943873;
	bh=9oVNNZ9gajyC4vBNkwnPdguRYKdmppTILnBBIc8dM+k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=X1+NrQf93o/aWV05yNGskk09HAXaxiPl5eG0t67s8mv5QvGjTCMsKqDJ7IbpnOKpr
	 Y/z/TW2bfRtYUTF3cISbLpcND48+fFD7t2N7VThXxlC2waS5ycbFx4gLM9NWnyxO9X
	 Qfw43iGposSvpzEZoatGl+eduNi+IADOyH6PZQr/wAtGdxiJzHKBK4a1iugIPNazYs
	 2Lb9/J2FljJDQAw+Vyk1A9JkZg5IxDwghGdVKA+02Dv91sUzgLo4/e8d6oEL/HN/fZ
	 jNC1A2i+kZ7kcqHQ8xJFTIrlqxWvRd4+CKpo9PTecV8XzRbzz99QykE88cr/QBgAEH
	 XKG6ewqg6TxfXpkiaIdaX5i1JfZiPGitO6cwtNWCz+Su1gaKdLuBTpmnTblYplYSUl
	 vU2Mdg5uZJWrDHmR1ICqw3yHjriKNZd4yr9/VvKLvf7tyDzAdIZrAySOWWlC3l4235
	 7/fKukTVjSRsUQc1rSNkmexLZRTqiZfTU696edQ0WuWzl7sIDrUHrahU1qXFbZ8dJ+
	 NEI59+P7FLM4IyyNHgimvGJRqgQqJ6NrH98p/aurd5yazTylrTxvQ0w6N5RXxCUlMQ
	 kmN5e3mo8mY6ZXpbZh/LEbFycDWfnALfCJ4xo5/lxY3jv9ZbO54h9afDTleaayl6EC
	 GO+6FCsmukJqTcegf9/N9rxA=
Received: by sphereful.davidgow.net (Postfix, from userid 119)
	id 4C532200D18; Sun, 29 Nov 2026 17:17:53 +0800 (AWST)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=davidgow.net;
	s=201606; t=1795943871;
	bh=9oVNNZ9gajyC4vBNkwnPdguRYKdmppTILnBBIc8dM+k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=oa8b9nArp4P5nK8Qb2GTpkZISVBYNVjOW9PICbLhyR9bWOB0qPZRS7FoS4Qvf0b9Z
	 tHHCrEVJd5zpFlqVLEiEsBtM/mB1ksRqlHgN43xUrEpEV/wDhd1qk/N2aOU+6NdvJX
	 zLaA6jSfu3EjHvHPvRkO43RBEYpL7aDxp1bhzhQNRCNgabR6W58eOaWDswz6tJa43l
	 /8b5jHbGPNbn1WAURKtXkXaQil+gxQTOMicPwkRZsTY0Y2+ve4lNailAjvbmqyEZov
	 eI+xH5qcsACLlrjPQ6sQIPexrk8WNerFr4LDXLwYuhRXQAbuBT7XITe8uZwgmzZdCG
	 Vaaq4PnarKwZgq8d7brUWOY5lYEjwA4Q2L6xeFpfEehGlQy+0uVmhRFJ1H9kCqlPjY
	 FlKsMbPPgKfgU5GlaxqjMKGuDhAKN2AnXuRbkmiAf+isfxSRfcV4GGom2uJyjU4bZn
	 zwSfCfoi5809ak6CYZnq61xSLnms1IK72hgEuroYAUERXlqQnUjO7ctPuksAmzWZ0D
	 j3sCcOD7pHgPX2YWgkSL3URv3ihXo++OR9QGzXZb79YWY3M/20nr1CAtv0faQJ8Y+l
	 wqui1E0j6QxVr3sFEkj1yG6Un8Uu4VMUBxXOVTRUvGrUI7Ux1u5o+RlSbrvdgS/Fx3
	 41/j2EvI0L3DNKwrKvBF2A8E=
Received: from [IPV6:2001:8003:8802:7000::9c4] (unknown [IPv6:2001:8003:8802:7000::9c4])
	by sphereful.davidgow.net (Postfix) with ESMTPSA id B26F6200D10;
	Sun, 29 Nov 2026 17:17:51 +0800 (AWST)
Message-ID: <c7f057f8-d3a9-4a21-bf50-b6df32294b8b@davidgow.net>
Date: Sun, 29 Nov 2026 17:17:48 +0800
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
Subject: Re: [PATCH] x86/e820: Add KUnit tests for table sanitizing and range
 update
To: Andrey Zakharov <dedemorow@gmail.com>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 raemoar63@gmail.com, linux-kselftest@vger.kernel.org,
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
References: <179576714578.1671685.15482503905360730523.b4-review@b4>
 <20261128114850.1683690-1-dedemorow@gmail.com>
Content-Language: fr
From: David Gow <david@davidgow.net>
In-Reply-To: <20261128114850.1683690-1-dedemorow@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 28/11/2026 à 7:48 PM, Andrey Zakharov a écrit :
> Hi David,
> 
> Thank you for the review and for running the tests.
> 
>> I do think there'd be some benefit going forward to extending this to
>> cover other parts of the e820 handling code [...]
> 
> If you have not started polishing your sketch yet, I would be happy to
> try turning it into a proper follow-up patch on top of this one. I would
> mention you with a Suggested-by tag, or however you prefer, since the
> idea and the stub approach are yours. Would that be OK with you?
Sounds good. I've not done any more than the sketch I've sent out (and
my computer has decided to die this week), so I'm definitely okay with
you taking it over. I think there's a lot of scope for doing further
tests which intercept the generation of the e820 table, not just the
example I had, though I'd probably wait until some more x86 folks are on
board before putting too much time into it.

Cheers,
-- David
