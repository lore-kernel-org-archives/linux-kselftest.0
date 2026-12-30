Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669189;
	b=hQ263FXZKjVYBQmk07og8K66URRntXhxePHIW7LMo2nG6s/jTCJF4dMg35tBGrDk/EoH
	 lpnoAPqa1ItLGhx3sWLY22gGQDnc+VjMWXJjFZPE16lBhvdI/wvVvpzRbHHP86F++98KU
	 Ipwy6vcs7QokwHszaSKKSbvF4aj+rNphl2FQHY5x7kn+DePgwzO59PAvO+wdLY5J/iRj6
	 tComYz6m9p8FtGKGsY+EfY+jAXkpi6pcBSZTaXwt2twszo5R/MF+/cQdY6jfDwFWceoYi
	 FzhICHPW45l3YnV5P1DG/WCfPrjJT+AciY8rSd/NErsuQkdHdqyB8gA54uOY/zSNDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669189;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=tEZOSYx3IhTOQVtbqo3pxw8anjQ7vE+trVdJOxmBT2s=;
	b=eFWubwSczajzPiBZYfl8Py/b1yt7kEeekQDsD7lRznVq1+YD4wyXsY1x/o36L653n9Zc
	 R3YmwCEE+QMnH6hOzmqKGE9LZS/7CoFREaxyvJuD3vz+FbYPgQZQ9i9upcPXziiva6sZD
	 pnUlNrSje3YXMiNT/IkUzAWEaUZ1Y5JVLGhRRYEJxBNRpRGAjT9CyiDPVpZ9kJZ86kCdK
	 6DlW5Lq3J12KrVfzl+5svIaytoSpp4jxxSAQII7gxJfmQAozDuzTKXT8HmXfG4vN9FNiN
	 HWSvibKfnu3Pc5ITt/6B8DUNTciHg6y1O6Fm8jRpDVL5Pif+L0rmyIoG3BcnN9Ay9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=jYKIDVA6;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134E5606A31F;
	Wed, 30 Dec 2026 22:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=jYKIDVA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798669187;
	bh=yDLR+gHRFkDqW5LE2gfA/vwdZe8Tov1ZcVDbrpICNOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jYKIDVA65Y3nrk35iOiBHL++peBYn0I5q9u8lrHFANDVS06yUa6XV+cDLHldGF8K7
	 2NCgMRRk0m7KRDl6SoXcgpWw1joHOpqP2gPVwR0iubNxbTZ5/G3xYaDYY1lFoJ8kMT
	 M3RYSuHFMras8fosXPtOY9+LhN5WW8HkmttK5ijs=
Date: Wed, 30 Dec 2026 23:19:46 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: David Laight <david.laight.linux@gmail.com>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Message-ID: <f19d7646-2242-44b4-ac24-38eb659dee96@message-id.t-8ch.de>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
 <20261230135747.406694-3-danishkhateeb03@gmail.com>
 <01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
 <20261230194131.5193ed64@pumpkin>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261230194131.5193ed64@pumpkin>

On 2026-12-30 19:41:31+0000, David Laight wrote:
> On Wed, 30 Dec 2026 16:56:47 +0100
> Thomas Weißschuh <linux@weissschuh.net> wrote:
> > On 2026-12-30 07:57:44-0600, Danish Khateeb wrote:
> > > Base 1 is invalid, but strtol() accepts it.
> > > 
> > > Also return directly if the base is invalid. endptr is then no longer
> > > set, which matches glibc and makes the next fix simpler.
> > > 
> > > Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
> > > Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> > > ---
> > > 
> > > Notes:
> > >     An LLM was used to help with this patch.
> > > 
> > >  tools/include/nolibc/stdlib.h                | 4 ++--
> > >  tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
> > >  2 files changed, 4 insertions(+), 3 deletions(-)
> > > 
> > > diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> > > index cccb8922bde7..1d5f2b000266 100644
> > > --- a/tools/include/nolibc/stdlib.h
> > > +++ b/tools/include/nolibc/stdlib.h
> > > @@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
> > >  	uintmax_t val = 0, limit, old_val;
> > >  	char c;
> > >  
> > > -	if (base < 0 || base > 36) {
> > > +	if (base < 0 || base == 1 || base > 36) {
> > >  		SET_ERRNO(EINVAL);
> > > -		goto out;
> > > +		return 0;
> > >  	}
> > >  
> > >  	while (isspace(*nptr))
> > > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> > > index f8f1c30bf5ff..fa605a84737c 100644
> > > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > > @@ -658,7 +658,7 @@ enum strtox_func {
> > >  static __attribute__((unused))
> > >  int expect_strtox(int llen, enum strtox_func func, const char *input, int base, intmax_t expected, int expected_chars, int expected_errno)
> > >  {
> > > -	char *endptr;
> > > +	char *endptr = (char *)input;  
> > 
> > This is not explained. I am also not a fan of setting this
> > unconditionally for all tests. It is only necessary when the base is
> > invalid.
> > 
> > What about the following? In its own commit.
> > 
> > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> > index 1ddbe1dd0619..c5819107a055 100644
> > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > @@ -673,7 +673,13 @@ int expect_strtox(int llen, enum strtox_func func, const char *input, int base,
> >                 return 1;
> >         }
> >         actual_errno = errno;
> > -       actual_chars = endptr - input;
> > +
> > +       if (actual_errno == EINVAL) {
> > +               /* Unsupported base, endptr is not set. */
> > +               actual_chars = expected_chars;
> 
> Would it be better to check that endptr hasn't been set?
> So set it so somewhere 'random' before the test and check it is unchanged.

It's not required by the standard. So the other libcs used with
nolibc-test might not do it and we'd need to account for this.

> David
> 
> > +       } else {
> > +               actual_chars = endptr - input;
> > +       }
> > 
> > 
> > >  	int actual_errno, actual_chars;
> > >  	intmax_t r;  
> > 
> > (...)
