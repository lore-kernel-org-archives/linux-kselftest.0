Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900077;
	b=r/i0UPESyBe9kKIFNq09LTJZNPUrJN4qFfMXXT7tRwjS3WPsFrf7WikUIpeigjVcQ1pZ
	 y9xd9/55R1Rm7i41vVhFdLgDljkbCkHA1P3MsQw3+Az1eio9ACkCc+8IFijHyfksx17We
	 9h6n6M5R9r66WmP68t3mz1x+JnRCK4zGTNW4OfkZbO8C/DdN/ANFU8xdgykYiWu7Km1w9
	 btXNgT154vZRTDqCHXylrEc5GBCOCbB3Q968WEF2G+sAjvWLUdOSELqXe2RGiGSBO8uGa
	 OFpppOl1k+aTeRS2K3MpAvn+nyJ/DEiFG15cVQwV6QF8ksGEnfFuS5jZ1VnEUwfJWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TlWh6VZQ1eYi84kOhHWsgaNU5W+On54BjF3k9RQWFJs=;
	b=WO/N9icIHJLuHQC+fVncxZc3NHwgKVunmbkNjlRdSlsNb/taaTrRh7bAbAWqnOAs00cb
	 6omB46SGWPwELlWzAK3lndhJgEMfHcmeruJn6ZOCbdaCrGuc3CdKXYtcoxOsh9Kb0Q8ZK
	 GqaR2Hsi0sOsGusuxwD6Pib+x4v6RgOWWSAZt6Aq0zwYY5BI3ytVgZ2hd4ltRP3N65giL
	 6HNuNZ6Rng4GIqIqxq2aMYHm7xj97qI5ksc0VtRJh3X8KO/vR+WJFMMBWask7hoLsQZl5
	 0tgu48qNG8J0nCF1WsCBNn1GNMI/snC2BiMedgb09fA4nc5OJE1+7jrxPPDYeLsBy6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRv9VBDK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FEF606A31A;
	Tue, 22 Dec 2026 00:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRv9VBDK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D97A1F000D9;
	Tue, 22 Dec 2026 00:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900076;
	bh=TlWh6VZQ1eYi84kOhHWsgaNU5W+On54BjF3k9RQWFJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jRv9VBDKkY98z/Mm1ml2V65Va94qVVAJNKho/dUEeIVW+SwilW0qLBkQpZBa245l6
	 MGx7fOA766WxoCJSPTMZZ3i0r3ik+0UlSl4bHfKHxqqi3leQ7T/TcWWwkfFAu3T3Eb
	 vlGJmXgYlDBg2WOLHRzksFq9vy9g48fmRg7INvp1p9zlVOw2Hv/6Fp8kTNkjr6Tpvr
	 GoOqJ+HByU7hqdHiFNQ46jcdoYR4kmtUuVPjZSxcHZ0TYRLteW2hSzVSBqAdOIM/K4
	 1WEsvsT4ld4UGGfhichAWHmEwcFEoFkrh7cPEjR0cu3h2m60kPpG7L4yzNRStZLE2z
	 N2xlOgGOzcibA==
From: SJ Park <sj@kernel.org>
To: Zenghui Yu <zenghui.yu@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	linux-kselftest@vger.kernel.org,
	shuah@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	surenb@google.com,
	hao.ge@linux.dev,
	abhishekbapat@google.com,
	brauner@kernel.org,
	aniketgattani@google.com,
	peterz@infradead.org,
	thehajime@gmail.com
Subject: Re: [PATCH] selftests: Add missing generated files to .gitignore
Date: Mon, 21 Dec 2026 16:40:54 -0800
Message-ID: <20261222004054.159854-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261108072735.36842-1-zenghui.yu@linux.dev>
References: 
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun,  8 Nov 2026 15:27:35 +0800 Zenghui Yu <zenghui.yu@linux.dev> wrote:

> Add .gitignore entries for test binaries that are generated during
> a build but leave git status dirty, and add the missing .gitignore
> files for the alloc_tag and nommu directories.

The sentence seems unnecessarily long, but I don't really mind.

Looks good to me.

> 
> Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
