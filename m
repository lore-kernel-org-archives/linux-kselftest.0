Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567739;
	b=Q1sDHTlmeJoe+TWjdSiBbEOVigUn87V9aT+OrPWIhQo8NOLChcS7zDoT7RP3WeXsADUW
	 Edpo9NoK8p1bzhcaMzpO2yXz85lOebsFvoI78vCbD0Hvsj3/UtROP9IedRnP2UNQIB0RP
	 WKQDKNOXVsp0Fihc8aF5LFgvb6Vzniw3hO60o/YmZnN5ZSIU1kKkQ9SpRzB+Si6FiUjCM
	 OAZJc8ojXAn8lDNmdPXPx7tkFa3iTAxHGAceWpu+fXmSnHq20e4YInTPF8jpQdojJqItv
	 MXkujf0qbJ1wBvBzlka/CblB++OHLxau+aXNpkPzOCWo/UpliEGldOPHEyjvL7gkCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567739;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ACEGJHHzZTOGNWFrTcsxqtzF5E/lvleUIosOMX4M0vw=;
	b=3+bh016iPDYQYeq2Qyq14VrobOYeFLUU8qbS3ntLYjUdmgeaDyOmJOO/zIcShVHSG/mN
	 uX875X/F5rhwgHpcXF7wJyXZmd6nFIrGO6VGHLOOVl0SVkXxJC5a1y0qqTEMnbkosnCbA
	 DLIRYPM06//N+w2NBDd0gP0Tkb2tAXQ76/KpU/LqhCBkExC8fE2sZPmRbD8BGhNDWSX7G
	 1CfWEh7EaVffMiJIz/ThGF10R0BGWlLQyOp60BDdtsPPI56B/I5kULTR5M8vkXGfen4ZD
	 vEwrCKFcXYGUNzB3axg8DARmImsMhcOeYHkaP2suURhxNkg1EbvR8qCLc12m4Ji3JNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek0SUe9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6198606A6A7;
	Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek0SUe9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E5A1F000DB;
	Tue, 29 Dec 2026 18:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567739;
	bh=ACEGJHHzZTOGNWFrTcsxqtzF5E/lvleUIosOMX4M0vw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ek0SUe9XVoFpqphhPQ0WPeyS8yIyb57NzFUpvRAqlp2xLFDPIrcUhD4J/9PMiYILy
	 CeOvbl74PT37mzerXrpr8+0NGgo8oNZUVOJMeuSO9WKk6hpyUud5aedJWd6qChnbr6
	 MNMfFvLdZ2jONrpzp1TX5zUFOM2tVyXICPTsFZgBmdevsaIkTUI9OtsH2bklSjX/dE
	 3KDuPAyXRQjzT2EO5NecRV+1I8B1lGzNm8DHbGQ5wXRaTPieRd4ayTE7pl2/PKWycQ
	 Unr5+kvCvWTxRGkaDT20e5Pyc3FhqQbRrMLsHLCR10/jJBAoiEsM+AN6TYfarQ4xXt
	 jFPXKPRDSq3qg==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772924.942462.14458500768882143915.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=350; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=QCAodZ7bnptRx1ikV/5pEAHCx8BA0CM9sSNZi/jdIOY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/czdM0u5aNW4E5xuaxJ1vydS3f3ekrZbe2fB
 eplVsMId+2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MwAKCRC7dyhM23N6
 3ieYD/91L9RXGvGrjopiHA8C7YK1wcTjzpl4Da24SsmaElXLJo02B9i23i235HOjz7fasVYk6OV
 N1ccwjNyUhRwAcE9mGXmRF26CVVVHAzC1AAYKKovrwt6lD69hdFe3KdAnt7v3ZyswKKHFxb7v2q
 m/xaWSaYP/gNsXa1ngUjjdBtYRI3bEeO0qSgkTwuQVmt3sIqMYMAnVhkY66H30bQhdEANx/xNMA
 Upu2dU5GG2DvwiYSZGa6p8m6YauGzQGej6IsLH6/4R6GMFEpH7Rhr/WOnXIJtLTJ9nG96q4m6OP
 dnHDw8ARhDzFM06oZbdNYoQ97rl0TrK+QAmZJphTZr+WTriXDyCu/CL2uln74nYhwWqasE/Ygpc
 RS+crsmi1JwedPjREijU3mEqMme0GOTjxpDHP8TiX+SUiIUuZPM+aHFMuC/f6K3PB5rNpGhTPmL
 W6LlhtcX5F2SWqSii+qV0t2Nl3wEoumeYeIi3tDebggT1MIRbIwH7L1Ds0+XTAewhshru0wYZzV
 oyRGzO65JuO4b8TGrcMye3STf0oqC/hi0b9+EVv1HAKFJCpPaGdrAgagaz9U8w4oAtAeAE6Ay+z
 Uo9eJmJPP8XHIeMkzezz/VH6EkOh+1intJTWWGLSzGAUOAV3Y5pSrCqmryV2joOtvTBoasYlyj/
 Uk7aN9yucLzD9EQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 29 Dec 2026 16:20:38 +0000, Chris Down <chris@chrisdown.name> wrote:
> Check that each retrieve is counted while the session is still open.
> Finishing the session should count its unretrieved file as dropped,
> while a file in an unclaimed session should still be held.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

